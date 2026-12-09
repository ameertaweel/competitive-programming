import Data.Maybe (fromJust)
import Text.Printf (printf)

import qualified Data.Text as T

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let (seedLine : pswdStartLine : pswdLengthLine : _) = lines input

  let (_ : seedStr : _) = words seedLine
  let (_ : _ : pswdStartStr : _) = words pswdStartLine
  let (_ : _ : pswdLengthStr : _) = words pswdLengthLine

  let seed = T.pack seedStr
  let pswdStart = (read pswdStartStr :: Int) + 100000000000000
  let pswdLength = (read pswdLengthStr :: Int)

  let pswd = map (originalChar seed) [pswdStart - 1 .. pswdStart - 1 + pswdLength - 1]

  printf "Password: %s\n" pswd

originalChar :: T.Text -> Int -> Char
originalChar seed idx =
  T.index seed (originalIdx seed idx)

originalIdx :: T.Text -> Int -> Int
originalIdx seed idx =
  let idxInSeed = (< (T.length seed))
   in until idxInSeed (prevIdx seed) idx

prevIdx :: T.Text -> Int -> Int
prevIdx seed idx =
  let step = findStep seed idx
      stepEnd = step
      stepIdx = idxInStep seed step idx
      stepIdxReversed = stepEnd - stepIdx - 1
   in step - 1 + stepIdxReversed

idxInStep :: T.Text -> Int -> Int -> Int
idxInStep seed step idx =
  let stepStart = (T.length seed) + (((step - 1) * step) `div` 2)
   in idx - stepStart

-- My Original Implementation (Linear Search)

-- findStep :: T.Text -> Int -> Int
-- findStep seed idx =
--   let stepEndIndices = map (\n -> (n, (div (n * (n + 1)) 2))) [1 ..]
--       ((step, _) : _) = dropWhile ((< (idx - (T.length seed))) . snd) stepEndIndices
--   in step

-- Made Gemini Implement Binary Search For Me

firstG :: (Integral a, Ord b) => (a -> b) -> b -> a -> a -> Maybe a
firstG f target lo hi
  | lo > hi || f hi <= target = Nothing
  | otherwise                 = Just (go lo hi)
  where
    go l r
      | l == r         = l
      | f mid > target = go l mid
      | otherwise      = go (mid + 1) r
      where
        mid = l + (r - l) `div` 2

findStep :: T.Text -> Int -> Int
findStep seed idx =
  let target = toInteger (idx - T.length seed)
      tri n  = (n * (n + 1)) `div` 2
  in fromInteger . fromJust $ firstG tri target 1 (target + 1)
