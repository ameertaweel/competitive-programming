import Data.List (transpose)
import Text.Printf (printf)

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let lines = words input

  let totalInstructionsNeeded = sum (map instructionsNeeded lines)

  printf "Total Instructions Needed: %d\n" totalInstructionsNeeded

instructionsNeeded :: String -> Int
instructionsNeeded s =
  let counts =
        [ count
        | count <- [1 .. (length s) - 1],
          areInstructionsEnough s count
        ]
   in case counts of
        (count : _) -> count
        []          -> length s

areInstructionsEnough :: String -> Int -> Bool
areInstructionsEnough s count =
  let sameIndexChunks = transpose (chunksOf count s)
   in all id (map isChunkValid sameIndexChunks)

chunksOf :: Int -> [a] -> [[a]]
chunksOf _ [] = []
chunksOf n xs =
  let (chunk, rest) = splitAt n xs
   in chunk : chunksOf n rest

isChunkValid :: String -> Bool
isChunkValid s =
  let nonMissingChars = filter (/= '?') s
   in case nonMissingChars of
        (x : xs) -> all (== x) xs
        []       -> True
