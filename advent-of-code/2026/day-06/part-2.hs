import Text.Printf (printf)

import qualified Data.Set as S
import qualified Data.IntSet as IS
import qualified Data.Map.Strict as M
import qualified Data.Text as T

import Text.Read (readMaybe)

newtype InstructionMap = InstructionMap { unwrap :: (M.Map String (InstructionMap -> (Int, Int))) }

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let graph = foldl' processLine M.empty (lines input)

  let d1 = dist graph 2026 1 IS.empty (IS.singleton 2026) 0
  let d2 = dist graph 2026 2 IS.empty (IS.singleton 2026) 0
  let d3 = dist graph 2026 3 IS.empty (IS.singleton 2026) 0

  let c1 = circleRim (47, 30) d1
  let c2 = circleRim (29, 59) d2
  let c3 = circleRim (56, 35) d3

  let intr = S.intersection c3 (S.intersection c1 c2)

  print c1
  print d1
  print c2
  print d2
  print c3
  print d3
  print intr

processLine :: M.Map Int IS.IntSet -> String -> M.Map Int IS.IntSet
processLine graph s =
  let (sh : st : _) = T.split (=='-') (T.pack s)
      src = read (T.unpack sh)
      dsts = map (read . T.unpack) (T.split (==',') st) :: [Int]

      srcEdgesCurr = M.findWithDefault IS.empty src graph
      srcEdgesNext = IS.union srcEdgesCurr (IS.fromList dsts)

      graph' = M.insert src srcEdgesNext graph

      updateDsts = \acc dst ->
        let edgesCurr = M.findWithDefault IS.empty dst acc
            edgesNext = IS.insert src edgesCurr
         in M.insert dst edgesNext acc

      graph'' = foldl' updateDsts graph' dsts
   in graph''

dist :: M.Map Int IS.IntSet -> Int -> Int -> IS.IntSet -> IS.IntSet -> Int -> Int
dist graph src dst seen frontier depth =
  case (IS.member dst frontier) of
    True  -> depth
    False ->
      let seenNext = IS.union seen frontier
          frontierNext = IS.difference (IS.unions (map (\v -> graph M.! v) (IS.toList frontier))) seenNext
       in dist graph src dst seenNext frontierNext (depth + 1)

circleRim :: (Int, Int) -> Int -> S.Set (Int, Int)
circleRim (centerX, centerY) radius =
  let pts =
        [ (centerX + dx, centerY + dy)
        | dx <- [ -radius .. radius ],
          dy <- [ -radius .. radius ],
          (abs dx) + (abs dy) == radius
        ]
   in S.fromList pts
