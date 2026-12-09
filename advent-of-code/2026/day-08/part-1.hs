import Text.Printf (printf)

import qualified Data.Text as T

import Text.Read (readMaybe)

main :: IO ()
main = do
  input <- readFile "./input.txt"

  let (seedLine : pswdStartLine : pswdLengthLine : _) = lines input

  let (_ : seedStr : _) = words seedLine
  let (_ : _ : pswdStartStr : _) = words pswdStartLine
  let (_ : _ : pswdLengthStr : _) = words pswdLengthLine

  let seed = T.pack seedStr
  let pswdStart = read pswdStartStr :: Int
  let pswdLength = read pswdLengthStr :: Int

  let extendPswd =
        \(current, n) ->
          let extension = T.reverse (T.take n (T.drop (n - 1) current))
           in (T.append current extension, n + 1)
  let longEnough =
        \(current, step) ->
          (T.length current) > (pswdStart - 1 + pswdLength)
  let (pswdSequence, _) = until longEnough extendPswd (seed, 0)

  let pswd = T.take pswdLength (T.drop (pswdStart - 1) pswdSequence)

  printf "Password: %s\n" pswd
