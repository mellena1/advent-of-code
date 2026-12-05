module AoC.Util
  ( countTrue,
    inputPath,
    parseLines,
    readInputPerLine,
    readInputAsGrid,
    printAnswer,
    trim,
    Grid,
    at,
    height,
    width,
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

parseGridWith :: (Char -> a) -> String -> [[a]]
parseGridWith charParser =
  map (map charParser) . lines

readInputAsGrid :: (Char -> a) -> FilePath -> IO (Grid a)
readInputAsGrid charParser =
  fmap (Grid . parseGridWith charParser) . readFile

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

countTrue :: [Bool] -> Int
countTrue = sum . map fromEnum

newtype Grid a = Grid [[a]]

instance (Show a) => Show (Grid a) where
  show (Grid rows) = unlines (map (concatMap show) rows)

at :: Int -> Int -> Grid a -> a
at x y (Grid rows) =
  rows !! y !! x

height :: Grid a -> Int
height (Grid rows) =
  length rows

width :: Grid a -> Int
width (Grid rows) =
  length (rows !! 0)
