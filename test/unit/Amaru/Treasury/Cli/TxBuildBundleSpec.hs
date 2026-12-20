{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}

{- |
Module      : Amaru.Treasury.Cli.TxBuildBundleSpec
Description : What @tx-build --bundle@ adds, and what it must not touch
License     : Apache-2.0

Runs the real emission path of @tx-build@ ('emitBuildResult') over a
built ADA disburse and checks four things about the @--bundle@ flag:

* without it, and with it, the @--out@ bytes, the @--report@ bytes and
  the trace are the same, and the bytes are the transaction that was
  built;
* a source that serves nothing gives a version 1 bundle and exactly one
  stderr line naming the first reference not served;
* a build that failed validation leaves no bundle;
* a bundle path naming @--out@ or @--report@ is refused by 'runTxBuild'
  before it reads the intent, and writes nothing.
-}
module Amaru.Treasury.Cli.TxBuildBundleSpec (spec) where

import Control.Exception
    ( SomeException
    , fromException
    , throwIO
    , try
    )
import Control.Monad (forM_)
import Control.Tracer (Tracer (..))
import Data.Aeson qualified as A
import Data.Aeson.KeyMap qualified as KeyMap
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Base16 qualified as B16
import Data.ByteString.Lazy qualified as BSL
import Data.IORef (modifyIORef', newIORef, readIORef)
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Encoding qualified as TE
import GHC.IO.Handle (hDuplicate, hDuplicateTo)
import Lens.Micro ((^.))
import Ouroboros.Network.Magic (NetworkMagic (..))
import System.Directory (doesFileExist, withCurrentDirectory)
import System.Exit (ExitCode (..))
import System.IO qualified as IO
import System.IO.Temp (withSystemTempDirectory)
import Test.Hspec
    ( Spec
    , beforeAll
    , describe
    , expectationFailure
    , it
    , shouldBe
    , shouldSatisfy
    )

import Cardano.Ledger.Api.Tx.Body (inputsTxBodyL)

import Amaru.Treasury.Build
    ( BuildResult (..)
    , ScriptResult (..)
    , runFromIntent
    )
import Amaru.Treasury.Build.Trace (BuildEvent)
import Amaru.Treasury.Bundle
    ( ProducerSource (..)
    )
import Amaru.Treasury.ChainContext (ChainContext (..))
import Amaru.Treasury.ChainContext.Fixture
    ( readSwapFixture
    , toFrozenContext
    )
import Amaru.Treasury.Cli.TxBuild
    ( BundleRequest (..)
    , TxBuildOpts (..)
    , emitBuildResult
    , runTxBuild
    )
import Amaru.Treasury.IntentJSON
    ( SomeTreasuryIntent
    , decodeTreasuryIntentFile
    )
import Amaru.Treasury.LedgerParse (txInToText)
import Amaru.Treasury.Trace (Severity (..))

fixtureDir :: FilePath
fixtureDir = "test/fixtures/disburse/ada"

data Built = Built
    { bIntent :: SomeTreasuryIntent
    , bResult :: BuildResult
    , bCtx :: ChainContext
    }

build :: IO Built
build = do
    parsed <- decodeTreasuryIntentFile (fixtureDir <> "/intent.json")
    some <- either (fail . ("intent: " <>)) pure parsed
    ctx <- toFrozenContext <$> readSwapFixture fixtureDir
    result <- runFromIntent ctx some
    pure Built{bIntent = some, bResult = result, bCtx = ctx}

-- | What one run of 'emitBuildResult' left behind.
data Run = Run
    { rOut :: Maybe ByteString
    , rReport :: Maybe ByteString
    , rBundle :: Maybe ByteString
    , rTrace :: [String]
    , rStderr :: Text
    , rExit :: Maybe ExitCode
    }

readIfExists :: FilePath -> IO (Maybe ByteString)
readIfExists p = do
    here <- doesFileExist p
    if here then Just <$> BS.readFile p else pure Nothing

{- | Run the real emission with stderr redirected to a file, the
trace collected, and every output file read back.
-}
run :: Built -> BuildResult -> Bool -> IO Run
run b result withBundle =
    runAt b result withBundle $ \dir ->
        (dir <> "/out.hex", dir <> "/report.json", dir <> "/bundle.json")

{- | Like 'run', with the (out, report, bundle) paths chosen from the
temporary directory.
-}
runAt
    :: Built
    -> BuildResult
    -> Bool
    -> (FilePath -> (FilePath, FilePath, FilePath))
    -> IO Run
runAt Built{..} result withBundle layout =
    withSystemTempDirectory "tx-build-bundle" $ \dir -> do
        let (out, report, bundle) = layout dir
            request =
                BundleRequest
                    { brqPath = bundle
                    , brqSource = ProducerSource (\_ -> pure Nothing)
                    , brqResolved = ccUtxos bCtx
                    }
        events <- newIORef []
        let tracer =
                Tracer
                    ( \e ->
                        modifyIORef' events (show (e :: BuildEvent) :)
                    )
        (outcome, err) <-
            captureStderr $
                try @SomeException $
                    emitBuildResult
                        tracer
                        (if withBundle then Just request else Nothing)
                        (Just out)
                        (Just report)
                        (NetworkMagic 764_824_073)
                        bIntent
                        result
        -- Only an exit is an outcome. Any other exception means the
        -- emission broke, and the spec must fail on it.
        exit <- case outcome of
            Right () -> pure Nothing
            Left e -> case fromException e of
                Just code -> pure (Just code)
                Nothing -> throwIO e
        rTrace <-
            fmap (T.unpack . T.replace (T.pack dir) "<dir>" . T.pack)
                . reverse
                <$> readIORef events
        rOut <- readIfExists out
        rReport <- readIfExists report
        rBundle <- readIfExists bundle
        pure
            Run
                { rStderr = err
                , rExit = exit
                , ..
                }

captureStderr :: IO a -> IO (a, Text)
captureStderr act = do
    withSystemTempDirectory "stderr" $ \dir -> do
        let path = dir <> "/stderr"
        h <- IO.openFile path IO.WriteMode
        IO.hFlush IO.stderr
        saved <- hDuplicate IO.stderr
        hDuplicateTo h IO.stderr
        r <- act
        IO.hFlush IO.stderr
        hDuplicateTo saved IO.stderr
        IO.hClose saved
        IO.hClose h
        bytes <- BS.readFile path
        pure (r, TE.decodeUtf8 bytes)

spec :: Spec
spec = describe "tx-build --bundle (#528)" $
    beforeAll build $ do
        it "leaves --out, --report and the trace as they are" $ \b -> do
            without <- run b (bResult b) False
            with <- run b (bResult b) True
            let built =
                    B16.encode (BSL.toStrict (brCborBytes (bResult b)))
            rOut without `shouldBe` Just built
            rOut with `shouldBe` rOut without
            rReport with `shouldBe` rReport without
            rReport without `shouldSatisfy` (/= Nothing)
            rTrace with `shouldBe` rTrace without
            rExit without `shouldBe` Nothing
            rExit with `shouldBe` Nothing

        it "writes nothing and says nothing without the flag" $ \b -> do
            without <- run b (bResult b) False
            rBundle without `shouldBe` Nothing
            rStderr without `shouldBe` ""

        it "writes version 1 and one stderr line when nothing is served" $
            \b -> do
                with <- run b (bResult b) True
                let first =
                        txInToText
                            ( Set.findMin
                                ( brFinalTxBody (bResult b)
                                    ^. inputsTxBodyL
                                )
                            )
                    ls = T.lines (rStderr with)
                    parsed = rBundle with >>= A.decodeStrict
                -- exactly one line: no blank one is dropped
                length ls `shouldBe` 1
                rStderr with `shouldSatisfy` T.isSuffixOf "\n"
                ls `shouldSatisfy` all (T.isInfixOf first)
                -- version exactly 1, and no producers
                case parsed of
                    Just (A.Object o) -> do
                        KeyMap.lookup "version" o
                            `shouldBe` Just (A.Number 1)
                        KeyMap.member "producers" o `shouldBe` False
                    _ -> expectationFailure "bundle is not a JSON object"

        it "leaves no bundle after a failed validation" $ \b -> do
            let failing =
                    (bResult b)
                        { brScriptResults =
                            [ r{srOutcome = Left "mutated"}
                            | r <- brScriptResults (bResult b)
                            ]
                        }
            -- the control: a script result to fail must exist
            brScriptResults (bResult b) `shouldSatisfy` (not . null)
            bad <- run b failing True
            rExit bad `shouldBe` Just (ExitFailure 1)
            rBundle bad `shouldBe` Nothing
            good <- run b (bResult b) True
            rBundle good `shouldSatisfy` (/= Nothing)

        -- 'runTxBuild' is given an intent that cannot be read, so a
        -- refusal is the first thing that can happen: nothing was
        -- connected to or built, and nothing may be written.
        describe "a --bundle path that names an output file"
            $ forM_
                [
                    ( "--out"
                    , \dir -> (dir <> "/same.hex", dir <> "/r.json", dir <> "/same.hex")
                    )
                ,
                    ( "--report"
                    , \dir -> (dir <> "/o.hex", dir <> "/same.json", dir <> "/same.json")
                    )
                ,
                    ( "--out through another spelling"
                    , \dir -> (dir <> "/same.hex", dir <> "/r.json", dir <> "/./same.hex")
                    )
                ]
            $ \(label, layout) ->
                it ("is refused before anything is read or written: " <> label) $
                    \_ -> do
                        clash <- runRefused layout
                        rExit clash `shouldBe` Just (ExitFailure 1)
                        rStderr clash
                            `shouldSatisfy` T.isInfixOf "--bundle names the same file"
                        untouched clash

        -- --out "-" is a file named "-" (only --report reads it as
        -- standard output), so a bundle at "./-" is the same file.
        it "is refused when --out is the file named - and the bundle is ./-" $
            \_ ->
                withSystemTempDirectory "tx-build-cwd" $ \cwd ->
                    withCurrentDirectory cwd $ do
                        clash <-
                            runRefused $ \dir ->
                                ("-", dir <> "/r.json", "./-")
                        rExit clash `shouldBe` Just (ExitFailure 1)
                        rStderr clash
                            `shouldSatisfy` T.isInfixOf "--bundle names the same file"
                        untouched clash

{- | Run 'runTxBuild' with the (out, report, bundle) paths chosen from a
temporary directory, an intent that does not exist, and the bundle
file already holding an earlier bundle.
-}
runRefused
    :: (FilePath -> (FilePath, FilePath, FilePath)) -> IO Run
runRefused layout =
    withSystemTempDirectory "tx-build-refused" $ \dir -> do
        let (out, report, bundle) = layout dir
        BS.writeFile bundle earlierBundle
        (outcome, err) <-
            captureStderr $
                try @SomeException $
                    runTxBuild
                        Nothing
                        (dir <> "/no.socket")
                        Debug
                        TxBuildOpts
                            { tboIntentPath = Just (dir <> "/no-intent.json")
                            , tboOutPath = Just out
                            , tboLog = Nothing
                            , tboReportPath = Just report
                            , tboBundlePath = Just bundle
                            }
        exit <- case outcome of
            Right () -> pure Nothing
            Left e -> case fromException e of
                Just code -> pure (Just code)
                Nothing -> throwIO e
        rOut <- readIfExists out
        rReport <- readIfExists report
        rBundle <- readIfExists bundle
        pure Run{rTrace = [], rStderr = err, rExit = exit, ..}

earlierBundle :: ByteString
earlierBundle = "an earlier bundle"

{- | Nothing was written: every output file is absent or is the earlier
bundle, byte for byte, and the bundle is still there.
-}
untouched :: Run -> IO ()
untouched r = do
    rBundle r `shouldBe` Just earlierBundle
    [rOut r, rReport r]
        `shouldSatisfy` all (`elem` [Nothing, Just earlierBundle])
