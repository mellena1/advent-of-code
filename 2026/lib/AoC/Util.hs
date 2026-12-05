module AoC.Util
  ( inputPath,
    parseLines,
    readInputPerLine,
    printAnswer,
    trim,
  )
where

import Data.Char (isSpace)
import Data.List (dropWhileEnd)
import System.Environment (getArgs)

-- | Parse one value per line.
parseLines :: (Read a) => String -> [a]
parseLines = map read . lines

-- | Read a whole file and parse one value per line.
readInputPerLine :: (Read a) => FilePath -> IO [a]
readInputPerLine = fmap parseLines . readFile

-- | Print the answer nicely
printAnswer :: String -> Int -> IO ()
printAnswer part answer =
  putStrLn (part ++ show answer)

trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace

inputPath :: IO FilePath
inputPath = do
  args <- getArgs
  pure $ case args of
    (p : _) -> p
    [] -> "example.txt"
