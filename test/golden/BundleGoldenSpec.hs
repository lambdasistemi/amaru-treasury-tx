{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}

{- |
Module      : BundleGoldenSpec
Description : Bundles tx-build writes, from the epic fixture and from frozen builds
License     : Apache-2.0

Two sources of transactions, one writer:

* the epic disburse transaction @a9b36924…@ and the 15 transactions
  that produced its inputs, frozen under @test/fixtures/bundle/@. The
  producers are served through a test producer source, the writer
  must produce a version 2 bundle, and every expected value (signer
  addresses, identities, deadline, bytes) is read from the frozen
  files, never retyped;
* the frozen ADA disburse and swap builds, written as version 1
  bundles because nothing is served for them.

When @BUNDLE_OUT_DIR@ is set, each bundle is also written there, so
that the @bundle-cwt@ check can hand the files to the real
@cwt bundle check@.
-}
module BundleGoldenSpec (spec) where

import Control.Monad (forM_)
import Data.Aeson qualified as A
import Data.Aeson.KeyMap qualified as KeyMap
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Base16 qualified as B16
import Data.ByteString.Lazy qualified as BSL
import Data.Foldable (toList)
import Data.IORef (modifyIORef', newIORef, readIORef)
import Data.List (find, sort)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Maybe (fromMaybe, maybeToList)
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Encoding qualified as TE
import Lens.Micro ((^.))
import Ouroboros.Network.Magic (NetworkMagic (..))
import System.Environment (lookupEnv)
import Test.Hspec
    ( Spec
    , describe
    , it
    , shouldBe
    , shouldSatisfy
    )

import Cardano.Ledger.Api.Tx (txIdTx)
import Cardano.Ledger.Api.Tx.Body
    ( collateralInputsTxBodyL
    , inputsTxBodyL
    , outputsTxBodyL
    , referenceInputsTxBodyL
    , reqSignerHashesTxBodyL
    )
import Cardano.Ledger.Api.Tx.Out (TxOut)
import Cardano.Ledger.Binary (decCBOR, decodeFullAnnotator)
import Cardano.Ledger.Conway (ConwayEra)
import Cardano.Ledger.Core (bodyTxL, eraProtVerLow)
import Cardano.Ledger.TxIn (TxId, TxIn (..), mkTxInPartial)
import Cardano.Tx.Ledger (ConwayTx)

import Amaru.Treasury.Build
    ( BuildResult (..)
    , runFromIntent
    )
import Amaru.Treasury.Bundle
    ( Bundle (..)
    , BundleEnvelope (..)
    , BundleProducer (..)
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
    ( SomeTreasuryIntent
    , decodeTreasuryIntentFile
    )

epicDir :: FilePath
epicDir = "test/fixtures/bundle"

mainnet :: NetworkMagic
mainnet = NetworkMagic 764_824_073

txIdOf :: TxIn -> TxId
txIdOf (TxIn i _) = i

-- | Write a bundle for the @cwt bundle check@ job, when it asked.
publish :: String -> Bundle -> IO ()
publish name bundle = do
    dir <- lookupEnv "BUNDLE_OUT_DIR"
    forM_ dir $ \d ->
        BS.writeFile (d <> "/" <> name <> ".bundle.json") $
            encodeBundle bundle

decodeTx :: ByteString -> ConwayTx
decodeTx bytes =
    either (error . show) id $
        decodeFullAnnotator
            (eraProtVerLow @ConwayEra)
            "ConwayTx"
            decCBOR
            (BSL.fromStrict bytes)

hexBytes :: Text -> ByteString
hexBytes = either error id . B16.decode . TE.encodeUtf8

-- | The frozen epic bundle, read as JSON.
data Epic = Epic
    { eTxHex :: Text
    , eIdentity :: Text
    , eDeadline :: A.Value
    , eSigners :: [Text]
    , eProducers :: [(Text, Text)]
    -- ^ identity, cborHex as carried
    , eExpectedSigners :: [Text]
    -- ^ epic-signers.txt
    }

loadEpic :: IO Epic
loadEpic = do
    raw <- BS.readFile (epicDir <> "/epic-bundle.json")
    A.Object top <-
        either fail pure (A.eitherDecodeStrict raw)
    txHex <- BS.readFile (epicDir <> "/epic-tx.hex")
    signersTxt <- BS.readFile (epicDir <> "/epic-signers.txt")
    let field k o = fromMaybe (error ("missing " <> show k)) (KeyMap.lookup k o)
        asText (A.String t) = t
        asText v = error ("not text: " <> show v)
        arr (A.Array a) = toList a
        arr v = error ("not an array: " <> show v)
        obj (A.Object o) = o
        obj v = error ("not an object: " <> show v)
        tx = obj (head (arr (field "transactions" top)))
    pure
        Epic
            { eTxHex = T.strip (TE.decodeUtf8 txHex)
            , eIdentity = asText (field "identity" tx)
            , eDeadline = field "deadline" tx
            , eSigners = asText <$> arr (field "signers" top)
            , eProducers =
                [ ( asText (field "identity" p)
                  , asText
                        ( field
                            "cborHex"
                            (obj (field "envelope" p))
                        )
                  )
                | pv <- arr (field "producers" top)
                , let p = obj pv
                ]
            , eExpectedSigners =
                filter (not . T.null) . T.lines $
                    TE.decodeUtf8 signersTxt
            }

-- | Each served producer keyed by the id the ledger computes for it.
producerBytes :: Epic -> Map TxId ByteString
producerBytes Epic{..} =
    Map.fromList
        [ (txIdTx (decodeTx bytes), bytes)
        | (_, hex) <- eProducers
        , let bytes = hexBytes hex
        ]

-- | Every output the producers made, by the reference that names it.
producedOutputs :: Epic -> Map TxIn (TxOut ConwayEra)
producedOutputs epic =
    Map.fromList
        [ (mkTxInPartial txId ix, out)
        | (txId, bytes) <- Map.toList (producerBytes epic)
        , (ix, out) <-
            zip
                [0 ..]
                ( toList
                    ( decodeTx bytes
                        ^. bodyTxL
                            . outputsTxBodyL
                    )
                )
        ]

-- | The epic transaction's inputs, spending then collateral then reference.
epicInputs :: ConwayTx -> [TxIn]
epicInputs tx =
    Set.toList (body ^. inputsTxBodyL)
        ++ Set.toList (body ^. collateralInputsTxBodyL)
        ++ Set.toList (body ^. referenceInputsTxBodyL)
  where
    body = tx ^. bodyTxL

-- | An intent only for the rationale the effects come from.
effectsIntent :: IO SomeTreasuryIntent
effectsIntent = do
    parsed <-
        decodeTreasuryIntentFile
            "test/fixtures/disburse/ada/intent.json"
    either (fail . ("intent: " <>)) pure parsed

sourceOf :: Map TxId ByteString -> IO (ProducerSource, IO [TxId])
sourceOf served = do
    asked <- newIORef []
    pure
        ( ProducerSource $ \i -> do
            modifyIORef' asked (i :)
            pure (Map.lookup i served)
        , reverse <$> readIORef asked
        )

spec :: Spec
spec = describe "bundle goldens (#528)" $ do
    describe "epic disburse a9b36924 with its 15 producers" $ do
        it "writes version 2 from the transactions served" $ do
            epic@Epic{..} <- loadEpic
            intent <- effectsIntent
            (source, _) <- sourceOf (producerBytes epic)
            let bytes = hexBytes eTxHex
                tx = decodeTx bytes
            producers <-
                collectProducers source (tx ^. bodyTxL)
            bundle <-
                either (fail . show) pure $
                    renderBundle
                        mainnet
                        intent
                        bytes
                        (producedOutputs epic)
                        producers
            publish "epic-v2" bundle
            bundleVersion bundle `shouldBe` 2
            length eProducers `shouldBe` 15
            fmap
                (sort . fmap (\p -> (bpIdentity p, beCborHex (bpEnvelope p))))
                (bndProducers bundle)
                `shouldBe` Just (sort eProducers)
            sort (bndSigners bundle)
                `shouldBe` sort eExpectedSigners
            length eExpectedSigners `shouldBe` 3
            btIdentity (bndTransaction bundle) `shouldBe` eIdentity
            beCborHex (btEnvelope (bndTransaction bundle))
                `shouldBe` eTxHex
            (A.toJSON <$> btDeadline (bndTransaction bundle))
                `shouldBe` case eDeadline of
                    A.Null -> Nothing
                    v -> Just v
            -- the fixture's own signers agree with the oracle
            sort eSigners `shouldBe` sort eExpectedSigners

        it "asks the source once for each producing transaction" $ do
            epic <- loadEpic
            (source, askedIds) <- sourceOf (producerBytes epic)
            let tx = decodeTx (hexBytes (eTxHex epic))
                wanted =
                    Set.fromList
                        (txIdOf <$> epicInputs tx)
            _ <- collectProducers source (tx ^. bodyTxL)
            asked <- askedIds
            Set.size wanted `shouldBe` 15
            Set.fromList asked `shouldBe` wanted
            length asked `shouldBe` Set.size wanted

        it "falls back to version 1 naming the first reference not served" $ do
            epic <- loadEpic
            let tx = decodeTx (hexBytes (eTxHex epic))
                inputs = epicInputs tx
                -- withhold the producer of the last input: the
                -- first reference to name is then the first input
                -- that producer made.
                withheld = txIdOf (last inputs)
                expected =
                    fromMaybe
                        (error "no input of the withheld producer")
                        (find ((== withheld) . txIdOf) inputs)
            (source, _) <-
                sourceOf (Map.delete withheld (producerBytes epic))
            collectProducers source (tx ^. bodyTxL)
                `shouldReturnProducers` NotServed expected
            length (Map.delete withheld (producerBytes epic))
                `shouldBe` 14

    describe "frozen builds, nothing served"
        $ forM_
            [ ("ada-disburse", "test/fixtures/disburse/ada")
            , ("swap", "test/fixtures/swap")
            ]
        $ \(name, dir) ->
            it ("writes a version 1 bundle for the " <> name <> " build") $ do
                parsed <- decodeTreasuryIntentFile (dir <> "/intent.json")
                some <- either (fail . ("intent: " <>)) pure parsed
                ctx <- toFrozenContext <$> readSwapFixture dir
                result <- runFromIntent ctx some
                let resolved =
                        Map.fromList
                            ( brWalletInputs result
                                ++ brTreasuryInputs result
                                ++ maybeToList (brCollateralInput result)
                            )
                            <> ccUtxos ctx
                    none = ProducerSource (\_ -> pure Nothing)
                producers <-
                    collectProducers none (brFinalTxBody result)
                bundle <-
                    either (fail . show) pure $
                        renderBundle
                            mainnet
                            some
                            (BSL.toStrict (brCborBytes result))
                            resolved
                            producers
                publish name bundle
                bundleVersion bundle `shouldBe` 1
                btIdentity (bndTransaction bundle)
                    `shouldBe` brTxId result
                let decoded =
                        A.decodeStrict (encodeBundle bundle)
                            :: Maybe A.Value
                decoded `shouldSatisfy` (/= Nothing)
                -- cwt cannot see a missing fee-wallet signer, so the file
                -- itself carries the check: the keys the body requires
                -- plus the one wallet key that funds and collateralises.
                let required =
                        Set.size
                            ( brFinalTxBody result
                                ^. reqSignerHashesTxBodyL
                            )
                    fileSigners = case decoded of
                        Just (A.Object o) ->
                            case KeyMap.lookup "signers" o of
                                Just (A.Array xs) -> length xs
                                _ -> 0
                        _ -> 0
                required `shouldSatisfy` (> 1)
                fileSigners `shouldBe` required + 1
  where
    shouldReturnProducers act expected = do
        actual <- act
        actual `shouldBe` expected
