import AoC.Util (inputPath, printAnswer, readInputPerLine)
import Data.List
import Data.List.NonEmpty qualified as NE
import Data.Ord

groupDuplicates :: [Int] -> [NE.NonEmpty Int]
groupDuplicates input =
  NE.group (sort input)

takeFromGroups :: Int -> [NE.NonEmpty Int] -> [Int]
takeFromGroups count =
  map NE.head . take count

threeIdsGivenSortOrder :: (NE.NonEmpty Int -> NE.NonEmpty Int -> Ordering) -> [Int] -> [Int]
threeIdsGivenSortOrder cmp input =
  takeFromGroups 3 (sortBy cmp (groupDuplicates input))

threeMostCommon :: [Int] -> [Int]
threeMostCommon =
  threeIdsGivenSortOrder (flip (comparing length))

threeLeastCommon :: [Int] -> [Int]
threeLeastCommon =
  threeIdsGivenSortOrder (comparing length)

partOne :: [Int] -> Int
partOne input =
  product (threeMostCommon input)

partTwo :: [Int] -> Int
partTwo input =
  product (threeLeastCommon input)

main :: IO ()
main = do
  path <- inputPath
  input <- readInputPerLine inputPath :: IO [Int]
  printAnswer "Part One: " (partOne input)
  printAnswer "Part Two: " (partTwo input)
