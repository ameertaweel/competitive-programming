import Data.List (nub)
import Numeric (showOct)
import Text.Printf (printf)
import Text.Read (readMaybe)

import qualified Data.Text as T

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let buttons = map (filter (\x -> x /= '[' && x /= ']')) (words input)
  let funcs = map buttonToFunction buttons

  let allNumbers =
        [ f3 (f2 (f1 0))
        | let n = length funcs,
          f1 <- funcs,
          f2 <- funcs,
          f3 <- funcs
        ]
  let uniqueNumbers = nub allNumbers

  printf "Sum: %d\n" (sum uniqueNumbers)

buttonToFunction :: String -> Int -> Int
buttonToFunction ('*' : xs) =
  let multiplier = read xs :: Int
   in \state -> state * multiplier
buttonToFunction ('/' : xs) =
  let denominator = read xs :: Int
   in \state -> div state denominator
buttonToFunction "oct" = \state -> read (toOctal state)
buttonToFunction "bksp" = \state -> div state 10
buttonToFunction xs =
  case (readMaybe xs :: Maybe Int) of
    Just n -> \state -> (state * (10 ^ (length xs))) + n
    Nothing -> \state ->
      let (a : b : _) = T.splitOn (T.pack "->") (T.pack xs)
       in read (T.unpack (T.replace a b (T.pack (show state))))

toOctal :: Int -> String
toOctal n = showOct n ""
