import Data.Char (isSpace)
import Data.List (dropWhileEnd)
import Data.Maybe (fromJust)
import Text.Printf (printf)

-- Remove leading and trailing white space from a String.
strip :: String -> String
strip = dropWhileEnd isSpace . dropWhile isSpace

data Waypoint = Red | Orange | Yellow | Green | Blue | Violet
  deriving (Show, Eq, Ord, Enum, Bounded)

charToWaypoint :: Char -> Maybe Waypoint
charToWaypoint 'r' = Just Red
charToWaypoint 'o' = Just Orange
charToWaypoint 'y' = Just Yellow
charToWaypoint 'g' = Just Green
charToWaypoint 'b' = Just Blue
charToWaypoint 'v' = Just Violet
charToWaypoint _   = Nothing

cost :: (Waypoint, Waypoint) -> Int
cost (from, to) =
  case compare from to of
    LT -> (fromEnum to) - (fromEnum from)
    _  -> (fromEnum (maxBound :: Waypoint)) - (fromEnum from) + 1 + (fromEnum to) - (fromEnum (minBound :: Waypoint))

main :: IO ()
main = do
  contents <- readFile "./input.txt"

  let transitionsNext = map (fromJust . charToWaypoint) (strip contents)
  let transitionsPrev = (minBound :: Waypoint) : init transitionsNext

  let transitions = zip transitionsPrev transitionsNext

  let costs = map cost transitions

  printf "Total Distance: %d\n" (sum costs)
