import Text.Printf (printf)

import qualified Data.Map.Strict as M
import qualified Data.Text as T

import Text.Read (readMaybe)

newtype InstructionMap = InstructionMap { unwrap :: (M.Map String (InstructionMap -> (Int, Int))) }

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let instructionsText = map words (lines input)

  let instructionsMap = InstructionMap (M.fromList (map processInstruction instructionsText))

  let shovelLoc = (((unwrap instructionsMap M.!) "SHOVEL") instructionsMap)

  let (shovelX, shovelY) = shovelLoc

  printf "Shovel Coordinates: %d,%d\n" shovelX shovelY


processInstruction :: [String] -> (String, InstructionMap -> (Int, Int))
processInstruction (name : "is" : "at" : loc : _) =
  let (x : y : _) = map (readOffset . T.unpack) (T.split (==',') (T.pack loc)) :: [Int]
   in (name, \map -> (x, y))
processInstruction (name : "is" : offset : "from" : loc : _) =
  let 
      (dx : dy : _) = map (readOffset . T.unpack) (T.split (==',') (T.pack offset)) :: [Int]
      lambda = \map ->
        let (x, y) = ((unwrap map) M.! loc) map
         in (x + dx, y + dy)
   in (name, lambda)
processInstruction (name : "is" : "between" : locA : "and" : locB : _) =
  let lambda = \map ->
        let (xA, yA) = ((unwrap map) M.! locA) map
            (xB, yB) = ((unwrap map) M.! locB) map
            x = div (xA + xB) 2
            y = div (yA + yB) 2
         in (x, y)
   in (name, lambda)

readOffset :: String -> Int
readOffset ('+' : xs) = read xs
readOffset xs         = read xs
