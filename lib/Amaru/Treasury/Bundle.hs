{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}

{- |
Module      : Amaru.Treasury.Bundle
Description : cardano-wallet-tools bundle written by tx-build
Copyright   : (c) Paolo Veronelli, 2026
License     : Apache-2.0

A bundle is the file a transaction-building tool hands an offline
signer: the unsigned transaction, the addresses that must sign it
and, in version 2, the transactions that produced its inputs. The
format is specified by cardano-wallet-tools (@docs/bundle.md@ at
commit 608e0f6); this module only writes it.

The writer is pure. The one effect it needs — asking where a
producing transaction can be read — is a 'ProducerSource' handed in
by the caller.
-}
module Amaru.Treasury.Bundle
    ( -- * Bundle value
      Bundle (..)
    , BundleTx (..)
    , BundleProducer (..)
    , BundleEnvelope (..)
    , bundleVersion

      -- * Producer source
    , ProducerSource (..)
    , ServedProducer (..)
    , Producers (..)
    , collectProducers
    , liveProducerSource
    , renderNotServedLine

      -- * Writing
    , BundleError (..)
    , renderBundleError
    , decodeBundleTx
    , renderBundle
    , bundleSigners
    , encodeBundle
    ) where

import Cardano.Crypto.Hash.Class (hashToBytes)
import Cardano.Ledger.Address (Addr (..), serialiseAddr)
import Cardano.Ledger.Allegra.Scripts (ValidityInterval (..))
import Cardano.Ledger.Api.Tx (txIdTx)
import Cardano.Ledger.Api.Tx.Body
    ( collateralInputsTxBodyL
    , inputsTxBodyL
    , referenceInputsTxBodyL
    , reqSignerHashesTxBodyL
    , vldtTxBodyL
    )
import Cardano.Ledger.Api.Tx.Out (TxOut, addrTxOutL)
import Cardano.Ledger.BaseTypes
    ( Network (..)
    , StrictMaybe (..)
    )
import Cardano.Ledger.Binary (decCBOR, decodeFullAnnotator)
import Cardano.Ledger.Conway (ConwayEra)
import Cardano.Ledger.Core
    ( TopTx
    , TxBody
    , bodyTxL
    , eraProtVerLow
    )
import Cardano.Ledger.Credential
    ( Credential (..)
    , StakeReference (..)
    )
import Cardano.Ledger.Hashes (extractHash)
import Cardano.Ledger.Keys (coerceKeyRole)
import Cardano.Ledger.TxIn (TxId (..), TxIn (..))
import Cardano.Node.Client.Provider (Provider)
import Cardano.Slotting.Slot (SlotNo (..))
import Cardano.Tx.Ledger (ConwayTx)
import Codec.Binary.Bech32 qualified as Bech32
import Data.Aeson (ToJSON (..), object, (.=))
import Data.Aeson.Encode.Pretty
    ( Config (..)
    , Indent (Spaces)
    , NumberFormat (Generic)
    , defConfig
    , encodePretty'
    , keyOrder
    )
import Data.ByteString (ByteString)
import Data.ByteString.Base16 qualified as B16
import Data.ByteString.Lazy qualified as BSL
import Data.List (nub)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Encoding qualified as TE
import Data.Word (Word32, Word64)
import Lens.Micro ((^.))
import Ouroboros.Network.Magic (NetworkMagic (..))

import Amaru.Treasury.ChainContext (networkFromMagic)
import Amaru.Treasury.IntentJSON
    ( RationaleJSON (..)
    , SomeTreasuryIntent (..)
    , TreasuryIntent (..)
    , rationaleDescriptionLines
    , rationaleJustificationLines
    )
import Amaru.Treasury.LedgerParse (txInToText)

-- | A text envelope: the @type@, @description@ and @cborHex@ keys.
data BundleEnvelope = BundleEnvelope
    { beType :: !Text
    , beDescription :: !Text
    , beCborHex :: !Text
    }
    deriving stock (Eq, Show)

-- | The one transaction a bundle asks to have signed.
data BundleTx = BundleTx
    { btIdentity :: !Text
    -- ^ hash of the body bytes, 64 hex digits
    , btEnvelope :: !BundleEnvelope
    , btDeadline :: !(Maybe Word64)
    -- ^ the body's validity upper bound
    , btEffects :: ![Text]
    -- ^ one line each
    }
    deriving stock (Eq, Show)

-- | A transaction that produced an input, carried as evidence.
data BundleProducer = BundleProducer
    { bpIdentity :: !Text
    , bpEnvelope :: !BundleEnvelope
    }
    deriving stock (Eq, Show)

-- | A bundle. Version 2 exactly when 'bndProducers' is present.
data Bundle = Bundle
    { bndCommand :: !Text
    , bndNetworkMagic :: !Word32
    , bndSigners :: ![Text]
    , bndTransaction :: !BundleTx
    , bndProducers :: !(Maybe [BundleProducer])
    }
    deriving stock (Eq, Show)

-- | @1@, or @2@ when the bundle carries producers.
bundleVersion :: Bundle -> Int
bundleVersion bundle = case bndProducers bundle of
    Nothing -> 1
    Just _ -> 2

{- | Where a producing transaction can be read: one lookup from a
transaction id to the bytes served for it, or 'Nothing' when it is
not served.
-}
newtype ProducerSource = ProducerSource
    { lookupProducer :: TxId -> IO (Maybe ByteString)
    }

-- | A producing transaction as served: its id and the bytes carried.
data ServedProducer = ServedProducer
    { spTxId :: !TxId
    , spBytes :: !ByteString
    }
    deriving stock (Eq, Show)

-- | Every producer served, or the first reference that was not.
data Producers
    = Served ![ServedProducer]
    | NotServed !TxIn
    deriving stock (Eq, Show)

{- | Ask the source for the transaction producing every spending,
collateral and reference input of the body, once per producing
transaction.

Bytes the source serves are taken only when they decode to a
transaction whose id is the one asked for; anything else counts as
not served, so a bundle never carries a producer cwt would refuse.
-}
collectProducers
    :: ProducerSource
    -> TxBody TopTx ConwayEra
    -> IO Producers
collectProducers (ProducerSource look) body =
    go [] Set.empty references
  where
    references =
        Set.toList (body ^. inputsTxBodyL)
            ++ Set.toList (body ^. collateralInputsTxBodyL)
            ++ Set.toList (body ^. referenceInputsTxBodyL)
    go acc _ [] = pure (Served (reverse acc))
    go acc seen (ref@(TxIn txId _) : rest)
        | txId `Set.member` seen = go acc seen rest
        | otherwise = do
            served <- look txId
            case served of
                Just bytes
                    | carries txId bytes ->
                        go
                            (ServedProducer txId bytes : acc)
                            (Set.insert txId seen)
                            rest
                _ -> pure (NotServed ref)
    carries txId bytes =
        either (const False) ((== txId) . txIdTx) $
            decodeBundleTx bytes

{- | The producer source @tx-build@ composes from the node and the
indexer it already uses. Neither serves transactions today (the node
protocol it speaks has no transaction lookup, and the indexer holds
UTxOs and treasury summaries), so this source serves nothing and a
live build writes a version 1 bundle.
-}
liveProducerSource :: Provider IO -> ProducerSource
liveProducerSource _ = ProducerSource (\_ -> pure Nothing)

-- | The one stderr line naming the first reference not served.
renderNotServedLine :: TxIn -> Text
renderNotServedLine ref =
    "bundle: version 1 written, no producing transaction served for "
        <> txInToText ref

-- | Why a bundle could not be written.
data BundleError
    = BundleDecodeTx !Text
    | BundleUnresolvedInput !TxIn
    | BundleByronInput !TxIn
    deriving stock (Eq, Show)

renderBundleError :: BundleError -> Text
renderBundleError = \case
    BundleDecodeTx err ->
        "cannot decode the built transaction: " <> err
    BundleUnresolvedInput ref ->
        "input "
            <> txInToText ref
            <> " is not resolved: its signer cannot be named"
    BundleByronInput ref ->
        "input "
            <> txInToText ref
            <> " is held at a Byron address: no bundle signer"

-- | Decode the transaction bytes @tx-build@ wrote.
decodeBundleTx :: ByteString -> Either BundleError ConwayTx
decodeBundleTx bytes =
    either (Left . BundleDecodeTx . T.pack . show) Right $
        decodeFullAnnotator
            (eraProtVerLow @ConwayEra)
            "ConwayTx"
            decCBOR
            (BSL.fromStrict bytes)

{- | Build the bundle for the transaction @tx-build@ wrote.

The signer set comes from the resolved inputs; the producers are an
input, from 'collectProducers': 'Served' makes a version 2 bundle,
'NotServed' a version 1 one.
-}
renderBundle
    :: NetworkMagic
    -> SomeTreasuryIntent
    -> ByteString
    -> Map TxIn (TxOut ConwayEra)
    -> Producers
    -> Either BundleError Bundle
renderBundle magic (SomeTreasuryIntent _ intent) bytes resolved producers = do
    tx <- decodeBundleTx bytes
    let body = tx ^. bodyTxL
    signers <-
        bundleSigners (networkFromMagic magic) body resolved
    pure
        Bundle
            { bndCommand = "amaru-treasury-tx tx-build"
            , bndNetworkMagic = unNetworkMagic magic
            , bndSigners = signers
            , bndTransaction =
                BundleTx
                    { btIdentity = txIdHex (txIdTx tx)
                    , btEnvelope =
                        BundleEnvelope
                            "Unwitnessed Tx ConwayEra"
                            "Ledger Cddl Format"
                            (hexText bytes)
                    , btDeadline = case body ^. vldtTxBodyL of
                        ValidityInterval _ (SJust (SlotNo s)) ->
                            Just s
                        _ -> Nothing
                    , btEffects = effects (tiRationale intent)
                    }
            , bndProducers = case producers of
                NotServed _ -> Nothing
                Served served ->
                    Just
                        [ BundleProducer
                            (txIdHex txId)
                            ( BundleEnvelope
                                "Tx ConwayEra"
                                "Ledger Cddl Format"
                                (hexText producer)
                            )
                        | ServedProducer txId producer <- served
                        ]
            }
  where
    effects rationale =
        filter (not . T.null) . fmap oneLine $
            rjLabel rationale
                : rationaleDescriptionLines rationale
                ++ rationaleJustificationLines rationale
    oneLine = T.unwords . T.words

{- | One enterprise address per payment key that must sign: every
required signer of the body and the key-hash payment credential of
every spent or collateral input, in that order, without duplicates.
Script-held inputs add no signer. An input the map does not resolve,
or one held at a Byron address, is an error: the list is never
silently shorter than the transaction needs.
-}
bundleSigners
    :: Network
    -> TxBody TopTx ConwayEra
    -> Map TxIn (TxOut ConwayEra)
    -> Either BundleError [Text]
bundleSigners network body resolved = do
    held <-
        traverse keyOf $
            Set.toList (body ^. inputsTxBodyL)
                ++ Set.toList (body ^. collateralInputsTxBodyL)
    pure . fmap enterprise . nub $
        required ++ concat held
  where
    required =
        [ coerceKeyRole key
        | key <- Set.toList (body ^. reqSignerHashesTxBodyL)
        ]
    keyOf ref = case Map.lookup ref resolved of
        Nothing -> Left (BundleUnresolvedInput ref)
        Just out -> case out ^. addrTxOutL of
            Addr _ (KeyHashObj key) _ -> Right [key]
            Addr _ (ScriptHashObj _) _ -> Right []
            AddrBootstrap _ -> Left (BundleByronInput ref)
    enterprise key =
        Bech32.encodeLenient
            ( either (error . show) id $
                Bech32.humanReadablePartFromText
                    ( case network of
                        Mainnet -> "addr"
                        Testnet -> "addr_test"
                    )
            )
            ( Bech32.dataPartFromBytes . serialiseAddr $
                Addr network (KeyHashObj key) StakeRefNull
            )

-- | The JSON bytes of the bundle file.
encodeBundle :: Bundle -> ByteString
encodeBundle =
    BSL.toStrict . encodePretty' config . toJSON
  where
    config =
        defConfig
            { confIndent = Spaces 2
            , confNumFormat = Generic
            , confTrailingNewline = True
            , confCompare =
                keyOrder
                    [ "version"
                    , "command"
                    , "networkMagic"
                    , "signers"
                    , "transactions"
                    , "producers"
                    , "identity"
                    , "envelope"
                    , "deadline"
                    , "effects"
                    , "type"
                    , "description"
                    , "cborHex"
                    ]
            }

instance ToJSON BundleEnvelope where
    toJSON BundleEnvelope{..} =
        object
            [ "type" .= beType
            , "description" .= beDescription
            , "cborHex" .= beCborHex
            ]

instance ToJSON BundleTx where
    toJSON BundleTx{..} =
        object
            [ "identity" .= btIdentity
            , "envelope" .= btEnvelope
            , "deadline" .= btDeadline
            , "effects" .= btEffects
            ]

instance ToJSON BundleProducer where
    toJSON BundleProducer{..} =
        object
            [ "identity" .= bpIdentity
            , "envelope" .= bpEnvelope
            ]

instance ToJSON Bundle where
    toJSON bundle@Bundle{..} =
        object $
            [ "version" .= bundleVersion bundle
            , "command" .= bndCommand
            , "networkMagic" .= bndNetworkMagic
            , "signers" .= bndSigners
            , "transactions" .= [bndTransaction]
            ]
                ++ [ "producers" .= producers
                   | Just producers <- [bndProducers]
                   ]

txIdHex :: TxId -> Text
txIdHex (TxId h) = hexText (hashToBytes (extractHash h))

hexText :: ByteString -> Text
hexText = TE.decodeUtf8 . B16.encode
