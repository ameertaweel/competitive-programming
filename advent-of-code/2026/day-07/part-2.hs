import Data.List (nub)
import Text.Printf (printf)
import System.Process (readProcess)

import qualified Data.Text as T

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let instructionsText = map words (lines input)
  let instructionsZ3 = 
        nub (concat (map toZ3 instructionsText))
        ++ [ "(check-sat)" , "(get-value (X_x))", "(get-value (X_y))"]

  result <- solveWithZ3 (unlines instructionsZ3)
  let (_: x: y: _) = lines result
  print x
  print y

toZ3 :: [String] -> [String]
toZ3 (name : "is" : "at" : loc : _) =
  let (x : y : _) = map (readOffset . T.unpack) (T.split (==',') (T.pack loc)) :: [Int]
   in
   [ printf "(declare-const %s_x Real)" name
   , printf "(declare-const %s_y Real)" name
   , printf "(assert (= %s_x %d))" name x
   , printf "(assert (= %s_y %d))" name y
   ]
toZ3 (name : "is" : offset : "from" : loc : _) =
  let (dx : dy : _) = map (readOffset . T.unpack) (T.split (==',') (T.pack offset)) :: [Int]
   in
   [ printf "(declare-const %s_x Real)" name
   , printf "(declare-const %s_y Real)" name
   , printf "(declare-const %s_x Real)" loc
   , printf "(declare-const %s_y Real)" loc
   , printf "(assert (= %s_x (+ %s_x %d)))" name loc dx
   , printf "(assert (= %s_y (+ %s_y %d)))" name loc dy
   ]
toZ3 (name : "is" : "between" : locA : "and" : locB : _) =
   [ printf "(declare-const %s_x Real)" name
   , printf "(declare-const %s_y Real)" name
   , printf "(declare-const %s_x Real)" locA
   , printf "(declare-const %s_y Real)" locA
   , printf "(declare-const %s_x Real)" locB
   , printf "(declare-const %s_y Real)" locB
   , printf "(assert (= %s_x (/ (+ %s_x %s_x) 2)))" name locA locB
   , printf "(assert (= %s_y (/ (+ %s_y %s_y) 2)))" name locA locB
   ]

readOffset :: String -> Int
readOffset ('+' : xs) = read xs
readOffset xs         = read xs

solveWithZ3 :: String -> IO String
solveWithZ3 smtScript = readProcess "z3" ["-in"] smtScript
