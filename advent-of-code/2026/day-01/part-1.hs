import qualified Data.IntMap.Strict as Map
import Data.List (sortOn)
import Text.Printf (printf)

main :: IO ()
main = do
  contents <- readFile "./input.txt"

  let ids = map read (words contents) :: [Int]

  let countsMap :: Map.IntMap Int
      countsMap =
        foldl'
          (\acc x -> Map.insertWith (+) x 1 acc)
          Map.empty
          ids
  let countsLst = reverse (sortOn snd (Map.toList countsMap))

  let ((id1, count1) : (id2, count2) : (id3, count3) : _) = countsLst

  printf
    "Most Common IDs: %d (%d), %d (%d), %d (%d)\n"
    id1
    count1
    id2
    count2
    id3
    count3

  printf "Product: %d\n" (id1 * id2 * id3)
