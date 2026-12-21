{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}

{- |
Module      : Amaru.Treasury.BundleSpec
Description : The bundle tx-build writes for a built transaction
License     : Apache-2.0

Builds two frozen fixtures (an ADA disburse and a swap) and checks the
bundle written for each against values read from the build itself or
from the intent, never from the writer under test:

* the transaction is the one that was built (identity, envelope,
  deadline);
* the signer set is the required signers of the body plus the wallet
  that funds and collateralises it, as enterprise addresses, without
  duplicates;
* an input the build cannot resolve is an error, not a shorter
  signer list;
* the file has exactly the keys @docs/bundle.md@ names.
-}
module Amaru.Treasury.BundleSpec (spec) where

import Control.Monad (forM_)
import Data.Aeson qualified as A
import Data.Aeson.Key qualified as Key
import Data.Aeson.KeyMap qualified as KeyMap
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Base16 qualified as B16
import Data.ByteString.Lazy qualified as BSL
import Data.Foldable (toList)
import Data.List (nub, sort)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Maybe (maybeToList)
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Encoding qualified as TE
import Lens.Micro ((^.))
import Ouroboros.Network.Magic (NetworkMagic (..))
import Test.Hspec
    ( Spec
    , beforeAll
    , describe
    , it
    , shouldBe
    , shouldSatisfy
    )

import Cardano.Crypto.Hash.Class (hashToBytes)
import Cardano.Ledger.Address (Addr (..))
import Cardano.Ledger.Allegra.Scripts (ValidityInterval (..))
import Cardano.Ledger.Api.Tx.Body
    ( inputsTxBodyL
    , reqSignerHashesTxBodyL
    , vldtTxBodyL
    )
import Cardano.Ledger.Api.Tx.Out (TxOut)
import Cardano.Ledger.BaseTypes (StrictMaybe (..))
import Cardano.Ledger.Conway (ConwayEra)
import Cardano.Ledger.Credential (Credential (..))
import Cardano.Ledger.Hashes (KeyHash (..))
import Cardano.Ledger.TxIn (TxIn)
import Cardano.Slotting.Slot (SlotNo (..))
import Codec.Binary.Bech32 qualified as Bech32

import Amaru.Treasury.Build
    ( BuildResult (..)
    , runFromIntent
    )
import Amaru.Treasury.Bundle
    ( Bundle (..)
    , BundleEnvelope (..)
    , BundleError (..)
    , BundleTx (..)
    , ProducerSource (..)
    , Producers (..)
    , bundleVersion
    , collectProducers
    , encodeBundle
    , renderBundle
    )
import Amaru.Treasury.ChainContext (ChainContext (..))
import Amaru.Treasury.ChainContext.Fixture
    ( readSwapFixture
    , toFrozenContext
    )
import Amaru.Treasury.IntentJSON
    ( RationaleJSON (..)
    , SomeTreasuryIntent (..)
    , TreasuryIntent (..)
    , WalletJSON (..)
    , decodeTreasuryIntentFile
    )
import Amaru.Treasury.IntentJSON.Common (parseTxIn)
import Amaru.Treasury.LedgerParse (addrFromText)

data Case = Case
    { cName :: String
    , cFixture :: FilePath
    , cIntent :: FilePath
    }

cases :: [Case]
cases =
    [ Case
        "ada disburse"
        "test/fixtures/disburse/ada"
        "test/fixtures/disburse/ada/intent.json"
    , Case
        "swap"
        "test/fixtures/swap"
        "test/fixtures/swap/intent.json"
    ]

data Built = Built
    { bIntent :: SomeTreasuryIntent
    , bResult :: BuildResult
    , bResolved :: Map TxIn (TxOut ConwayEra)
    }

build :: Case -> IO Built
build Case{..} = do
    parsed <- decodeTreasuryIntentFile cIntent
    some <- either (fail . ("intent: " <>)) pure parsed
    fixture <- readSwapFixture cFixture
    let ctx = toFrozenContext fixture
    result <- runFromIntent ctx some
    pure
        Built
            { bIntent = some
            , bResult = result
            , bResolved =
                Map.fromList
                    ( brWalletInputs result
                        ++ brTreasuryInputs result
                        ++ maybeToList (brCollateralInput result)
                    )
                    <> ccUtxos ctx
            }

mainnet :: NetworkMagic
mainnet = NetworkMagic 764_824_073

txBytes :: Built -> ByteString
txBytes = BSL.toStrict . brCborBytes . bResult

-- | The first spending input is the first reference to look for.
notServed :: Built -> Producers
notServed b =
    NotServed
        ( Set.findMin
            (brFinalTxBody (bResult b) ^. inputsTxBodyL)
        )

written :: Built -> IO Bundle
written b =
    either (fail . show) pure $
        renderBundle
            mainnet
            (bIntent b)
            (txBytes b)
            (bResolved b)
            (notServed b)

{- | An enterprise address spelled out from its parts: header byte
@0x61@ (mainnet, key-hash payment) then the 28 key-hash bytes, bech32
with the @addr@ prefix. Independent of the writer's own encoder.
-}
enterprise :: ByteString -> Text
enterprise keyHash =
    Bech32.encodeLenient
        ( either (error . show) id $
            Bech32.humanReadablePartFromText "addr"
        )
        (Bech32.dataPartFromBytes (BS.cons 0x61 keyHash))

{- | The signers the transaction needs: the required signers of the
body that was built, and the payment key of the wallet address the
intent names (it funds the build and is the collateral).
-}
expectedSigners :: Built -> [Text]
expectedSigners Built{bIntent = SomeTreasuryIntent _ intent, ..} =
    sort . nub $
        enterprise
            <$> requiredKeys
                ++ [walletKey]
  where
    requiredKeys =
        [ hashToBytes h
        | KeyHash h <-
            Set.toList
                ( brFinalTxBody bResult
                    ^. reqSignerHashesTxBodyL
                )
        ]
    walletKey =
        case addrFromText (wjAddress (tiWallet intent)) of
            Right (Addr _ (KeyHashObj (KeyHash h)) _) ->
                hashToBytes h
            other ->
                error
                    ( "wallet address is not a key-hash address: "
                        <> show other
                    )

keysOf :: A.Value -> [Text]
keysOf (A.Object o) = sort (Key.toText <$> KeyMap.keys o)
keysOf _ = []

spec :: Spec
spec = describe "bundle writer (#528)" $
    forM_ cases $ \c -> describe (cName c) $
        beforeAll (build c) $ do
            it "carries the transaction that was built" $ \b -> do
                bundle <- written b
                let tx = bndTransaction bundle
                    env = btEnvelope tx
                    upper =
                        case brFinalTxBody (bResult b)
                            ^. vldtTxBodyL of
                            ValidityInterval _ (SJust (SlotNo s)) ->
                                Just s
                            _ -> Nothing
                btIdentity tx `shouldBe` brTxId (bResult b)
                beType env `shouldBe` "Unwitnessed Tx ConwayEra"
                beDescription env `shouldBe` "Ledger Cddl Format"
                beCborHex env
                    `shouldBe` TE.decodeUtf8
                        (B16.encode (txBytes b))
                btDeadline tx `shouldBe` upper

            it "lists exactly the signers the transaction needs" $
                \b -> do
                    bundle <- written b
                    let expected = expectedSigners b
                    -- n > 1: a count, a set and a distinct count
                    -- must not coincide by accident.
                    length expected `shouldSatisfy` (> 1)
                    sort (bndSigners bundle) `shouldBe` expected
                    length (bndSigners bundle)
                        `shouldBe` length (nub (bndSigners bundle))

            it "writes the same signers into the serialized file" $
                \b -> do
                    bundle <- written b
                    top <- case A.decodeStrict (encodeBundle bundle) of
                        Just (A.Object o) -> pure o
                        _ -> fail "bundle is not a JSON object"
                    let fileSigners = case KeyMap.lookup "signers" top of
                            Just (A.Array xs) ->
                                [t | A.String t <- toList xs]
                            _ -> []
                    -- the fee wallet is among them: cwt cannot see
                    -- it missing, so the file itself is compared.
                    sort fileSigners `shouldBe` expectedSigners b

            it "refuses to shorten the signer list" $ \b -> do
                let walletIn = case bIntent b of
                        SomeTreasuryIntent _ intent ->
                            either error id $
                                parseTxIn (wjTxIn (tiWallet intent))
                    without = Map.delete walletIn (bResolved b)
                renderBundle
                    mainnet
                    (bIntent b)
                    (txBytes b)
                    without
                    (notServed b)
                    `shouldBe` Left (BundleUnresolvedInput walletIn)

            it "is version 1 and carries no producers when one is not served" $
                \b -> do
                    bundle <- written b
                    bundleVersion bundle `shouldBe` 1
                    bndProducers bundle `shouldBe` Nothing
                    bndNetworkMagic bundle `shouldBe` 764_824_073

            it "asks the source first for the first spending input" $
                \b -> do
                    let body = brFinalTxBody (bResult b)
                        none = ProducerSource (\_ -> pure Nothing)
                    result <- collectProducers none body
                    result `shouldBe` notServed b

            it "writes one-line effects from the rationale" $ \b -> do
                bundle <- written b
                let effects = btEffects (bndTransaction bundle)
                    label = case bIntent b of
                        SomeTreasuryIntent _ i ->
                            rjLabel (tiRationale i)
                effects `shouldSatisfy` (not . null)
                effects `shouldSatisfy` elem label
                effects
                    `shouldSatisfy` all
                        (\e -> not (T.null e) && T.all (/= '\n') e)

            it "writes the keys docs/bundle.md names, no others" $ \b -> do
                bundle <- written b
                let decoded =
                        A.decodeStrict (encodeBundle bundle)
                            :: Maybe A.Value
                top <- case decoded of
                    Just (A.Object o) -> pure o
                    _ -> fail "bundle is not a JSON object"
                keysOf (A.Object top)
                    `shouldBe` [ "command"
                               , "networkMagic"
                               , "signers"
                               , "transactions"
                               , "version"
                               ]
                KeyMap.lookup "version" top
                    `shouldBe` Just (A.Number 1)
                case KeyMap.lookup "transactions" top of
                    Just (A.Array txs) -> do
                        length txs `shouldBe` 1
                        forM_ txs $ \t -> do
                            keysOf t
                                `shouldBe` [ "deadline"
                                           , "effects"
                                           , "envelope"
                                           , "identity"
                                           ]
                            case t of
                                A.Object o ->
                                    fmap keysOf (KeyMap.lookup "envelope" o)
                                        `shouldBe` Just
                                            [ "cborHex"
                                            , "description"
                                            , "type"
                                            ]
                                _ -> fail "transaction is not an object"
                    _ -> fail "transactions is not an array"
