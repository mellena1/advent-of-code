import Data.List
import qualified Data.List.NonEmpty as NE
import Data.Ord

parseInput fileName =
  (map read . lines)
    <$> readFile fileName ::
    IO [Int]

threeMostCommon :: [Int] -> [Int]
threeMostCommon input =
  map NE.head (take 3 (sortOn (Down . length) (NE.group (sort input))))

threeLeastCommon :: [Int] -> [Int]
threeLeastCommon input =
  map NE.head (take 3 (sortOn length (NE.group (sort input))))

partOne :: [Int] -> Int
partOne input =
  product (threeMostCommon input)

partTwo :: [Int] -> Int
partTwo input =
  product (threeLeastCommon input)

main :: IO ()
main = do
  input <- parseInput "input.txt"
  print ("Part One: " ++ show (partOne input))
  print ("Part Two: " ++ show (partTwo input))
