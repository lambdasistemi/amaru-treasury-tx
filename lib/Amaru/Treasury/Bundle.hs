{-# LANGUAGE OverloadedStrings #-}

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

import Data.ByteString (ByteString)
import Data.Map.Strict (Map)
import Data.Text (Text)
import Data.Word (Word32, Word64)
import Ouroboros.Network.Magic (NetworkMagic)

import Cardano.Ledger.Api.Tx.Out (TxOut)
import Cardano.Ledger.BaseTypes (Network)
import Cardano.Ledger.Conway (ConwayEra)
import Cardano.Ledger.Core (TopTx, TxBody)
import Cardano.Ledger.TxIn (TxId, TxIn)
import Cardano.Node.Client.Provider (Provider)
import Cardano.Tx.Ledger (ConwayTx)

import Amaru.Treasury.IntentJSON (SomeTreasuryIntent)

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
bundleVersion = notImplemented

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
collateral and reference input of the body.
-}
collectProducers
    :: ProducerSource
    -> TxBody TopTx ConwayEra
    -> IO Producers
collectProducers = notImplemented

{- | The producer source @tx-build@ composes from the node and the
indexer it already uses. Neither serves transactions today.
-}
liveProducerSource :: Provider IO -> ProducerSource
liveProducerSource = notImplemented

-- | The one stderr line naming the first reference not served.
renderNotServedLine :: TxIn -> Text
renderNotServedLine = notImplemented

-- | Why a bundle could not be written.
data BundleError
    = BundleDecodeTx !Text
    | BundleUnresolvedInput !TxIn
    | BundleByronInput !TxIn
    deriving stock (Eq, Show)

renderBundleError :: BundleError -> Text
renderBundleError = notImplemented

-- | Decode the transaction bytes @tx-build@ wrote.
decodeBundleTx :: ByteString -> Either BundleError ConwayTx
decodeBundleTx = notImplemented

{- | Build the bundle for the transaction @tx-build@ wrote.

The signer set and the producers are inputs: the signers come from
the resolved inputs, the producers from 'collectProducers'.
-}
renderBundle
    :: NetworkMagic
    -> SomeTreasuryIntent
    -> ByteString
    -> Map TxIn (TxOut ConwayEra)
    -> Producers
    -> Either BundleError Bundle
renderBundle = notImplemented

{- | One enterprise address per payment key that must sign: every
required signer of the body and the key-hash payment credential of
every spent or collateral input.
-}
bundleSigners
    :: Network
    -> TxBody TopTx ConwayEra
    -> Map TxIn (TxOut ConwayEra)
    -> Either BundleError [Text]
bundleSigners = notImplemented

-- | The JSON bytes of the bundle file.
encodeBundle :: Bundle -> ByteString
encodeBundle = notImplemented

notImplemented :: a
notImplemented = error "Amaru.Treasury.Bundle: not implemented"
