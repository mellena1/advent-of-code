import AoC.Util (Grid, at, countTrue, height, inputPath, printAnswer, readInputAsGrid, width)

data GridToken = Tree | Ground deriving (Eq)

instance Show GridToken where
  show Tree = "#"
  show Ground = "."

parseAsToken :: Char -> GridToken
parseAsToken c = case c of
  '.' -> Ground
  '#' -> Tree
  _ -> error ("unknown c: " ++ show c)

isBox :: Grid GridToken -> Int -> Int -> Int -> Bool
isBox grid x y dist =
  dist <= (width grid - 1 - max x y) && at x y grid == Tree && at (x + dist) y grid == Tree && at x (y + dist) grid == Tree && at (x + dist) (y + dist) grid == Tree

numBoxesFromSpot :: Grid GridToken -> Int -> Int -> Int
numBoxesFromSpot grid x y =
  countTrue (map (isBox grid x y) [1 .. (width grid) - 1 - x])

partOne :: Grid GridToken -> Int
partOne grid =
  sum [numBoxesFromSpot grid x y | x <- [0 .. (width grid) - 2], y <- [0 .. (height grid) - 2]]

partTwo :: Grid GridToken -> Int
partTwo input =
  0

main :: IO ()
main = do
  path <- inputPath
  input <- readInputAsGrid parseAsToken path
  printAnswer "Part One: " (partOne input)
  printAnswer "Part Two: " (partTwo input)
