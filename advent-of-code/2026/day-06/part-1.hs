import Text.Printf (printf)

import qualified Data.IntSet as IS
import qualified Data.Map.Strict as M
import qualified Data.Text as T

import Text.Read (readMaybe)

newtype InstructionMap = InstructionMap { unwrap :: (M.Map String (InstructionMap -> (Int, Int))) }

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let graph = foldl' processLine M.empty (lines input)

  let withCenterOnly = until ((== 1) . M.size) (\g -> foldl' removeVertex g (findOuterVertices g)) graph

  let (center : _) = M.keys withCenterOnly

  printf "Center: %d\n" center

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

findOuterVertices :: M.Map Int IS.IntSet -> [Int]
findOuterVertices graph = M.keys (M.filter (\v -> IS.size v < 4) graph)

removeVertex :: M.Map Int IS.IntSet -> Int -> M.Map Int IS.IntSet
removeVertex graph v =
  case (graph M.!? v) of
    Just dsts ->
      let graph' = M.delete v graph

          updateDsts = \acc dst ->
            let edgesCurr = acc M.! dst
                edgesNext = IS.delete v edgesCurr
             in M.insert dst edgesNext acc

          graph'' = IS.foldl' updateDsts graph' dsts
       in graph''
    Nothing -> graph
