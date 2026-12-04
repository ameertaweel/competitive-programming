import Data.Array.Unboxed (UArray, listArray, (!))
import Data.Char (isSpace)
import Text.Printf (printf)

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let rows = words input

  let h = length rows
  let w =
        case rows of
          (r : _) -> length r
          []      -> 0

  let chars = filter (not . isSpace) input
  let bools = map (\x -> x == '#') chars

  let grid = listArray ((1, 1), (w, h)) bools :: UArray (Int, Int) Bool

  let squares = sum
          [ 1
          | row <- [1 .. h - 1],
            col <- [1 .. w - 1],
            let maxSide = min (w - col) (h - row),
            side <- [1 .. maxSide],
            rot <- [0 .. side - 1],
            grid ! (row             , col        + rot),
            grid ! (row + side - rot, col             ),
            grid ! (row        + rot, col + side      ),
            grid ! (row + side      , col + side - rot)
          ] :: Int

  printf "Total Squares: %d\n" squares
