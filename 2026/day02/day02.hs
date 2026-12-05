import AoC.Util (inputPath, printAnswer, trim)
import Data.List (delete, elemIndex, nub)

rainbow :: String
rainbow = "roygbv"

indexOfC :: Char -> Int
indexOfC c =
  case elemIndex c rainbow of
    Just i -> i
    Nothing -> error ("not in rainbow: " ++ show c)

distanceFromNext :: Char -> Char -> Int
distanceFromNext c next
  | diff > 0 = diff
  | otherwise = 6
  where
    diff = mod (indexOfC next - indexOfC c) 6

lettersLeft :: String -> String
lettersLeft s =
  nub s

maxPossibleDistanceAndRemove :: Char -> String -> (Char, Int, String)
maxPossibleDistanceAndRemove c s =
  (newChar, dist, rest)
  where
    letters = lettersLeft s
    (dist, newChar) = maximum [(distanceFromNext c ch, ch) | ch <- letters]
    rest = delete newChar s

findMaxDistanceForString :: (Char, Int, String) -> Int
findMaxDistanceForString (c, dist, s) =
  case s of
    "" -> dist
    _ -> findMaxDistanceForString (newC, (dist + newDist), newS)
  where
    (newC, newDist, newS) = maxPossibleDistanceAndRemove c s

partOne :: String -> Int
partOne input =
  sum (zipWith (\cur next -> distanceFromNext cur next) inputWithStart (drop 1 inputWithStart))
  where
    inputWithStart = "r" ++ input

partTwo :: String -> Int
partTwo input =
  findMaxDistanceForString ('r', 0, input)

main :: IO ()
main = do
  path <- inputPath
  input <- trim <$> readFile path
  printAnswer "Part One: " (partOne input)
  printAnswer "Part Two: " (partTwo input)
