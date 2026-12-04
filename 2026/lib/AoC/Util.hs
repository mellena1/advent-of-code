module AoC.Util
  ( parseLines,
    readInput,
    printAnswer,
  )
where

-- | Parse one value per line.
parseLines :: (Read a) => String -> [a]
parseLines = map read . lines

-- | Read a whole file and parse one value per line.
readInput :: (Read a) => FilePath -> IO [a]
readInput = fmap parseLines . readFile

-- | Print the answer nicely
printAnswer :: String -> Int -> IO ()
printAnswer part answer =
  putStrLn (part ++ show answer)
