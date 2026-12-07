import Numeric (showOct)
import Text.Printf (printf)
import Text.Read (readMaybe)

import qualified Data.IntSet as IS
import qualified Data.Text as T

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let buttons = map (filter (\x -> x /= '[' && x /= ']')) (words input)
  let funcs = map buttonToFunction buttons

  let limit = 10 ^ 4

  let uniqueNumbers = IS.toList (processAll limit funcs IS.empty (IS.singleton 0))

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

processAll :: Int -> [Int -> Int] -> IS.IntSet -> IS.IntSet -> IS.IntSet
processAll limit funcs seen unseen =
  let v = IS.minView unseen
   in case v of
        Just (u, us) ->
          let seenNext = IS.insert u seen
              next = map (\f -> f u) funcs
              elUnseen = \el -> (IS.notMember el seenNext) && (IS.notMember el us)
              elInRange = \el -> el < limit
              elValid = \el -> (elUnseen el) && (elInRange el)
              unseenNext = IS.union us (IS.fromList (filter elValid next))
           in processAll limit funcs seenNext unseenNext
        Nothing -> seen
