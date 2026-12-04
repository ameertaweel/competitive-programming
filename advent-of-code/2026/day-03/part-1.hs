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

  let squares =
        sum
          [ 1
          | col <- [1 .. w - 1],
            row <- [1 .. h - 1],
            grid ! (row, col),
            let maxSide = min (w - col) (h - row),
            side <- [1 .. maxSide],
            grid ! (row + side, col),
            grid ! (row, col + side),
            grid ! (row + side, col + side)
          ] ::
          Int

  printf "Total Squares: %d\n" squares
