module Days.Day03 (runDay) where

{- ORMOLU_DISABLE -}
import Data.List
import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map
import Data.Maybe
import Data.Set (Set)
import qualified Data.Set as Set
import Data.Vector (Vector)
import qualified Data.Vector as Vec
import qualified Util.Util as U

import qualified Program.RunDay as R (runDay, Day)
import Data.Attoparsec.Text
import Data.Void
import Util.Parsers as P
import Data.Function ((&))
{- ORMOLU_ENABLE -}

maxSize = 141

runDay :: R.Day
runDay = R.runDay inputParser partA partB

------------ PARSER ------------
inputParser :: Parser Input
inputParser = Map.keysSet <$> P.coordinateParser (\c -> if c == '#' then Just True else Nothing) 0

------------ TYPES ------------
type Input = Set (Int, Int)

type OutputA = Int

type OutputB = Int

------------ PART A ------------

isCorner :: Set (Int, Int) -> (Int, Int)-> Int -> Bool
-- isCorner points (x,y) size  = Set.member (x,y) points && Set.member (x+size,y) points
--                             && Set.member (x,y+size) points && Set.member (x+size,y+size) points
isCorner points point size = isCorner2 points point (size, 0)


countSquares :: Set (Int, Int) -> (Int, Int) -> Int
countSquares points (x,y) = [1..maxPotentialSize]
                            & filter (isCorner points (x,y))
                            & length
    where
        maxPotentialSize = min (maxSize - x) (maxSize - y)

partA :: Input -> OutputA
partA points = Set.toList points
               & map (countSquares points)
               & sum

------------ PART B ------------

generateCorners :: (Int, Int) -> (Int, Int) -> [(Int, Int)]
generateCorners (x,y) (dx, dy) = [(x,y), (x+dx, y+dy),
                                  (x-dy, y+dx), (x+dx-dy, y+dy+dx)]

isCorner2 :: Set (Int, Int) -> (Int, Int)-> (Int, Int) -> Bool
isCorner2 points point rotation  = all (`Set.member` points) corners
    where
        corners = generateCorners point rotation

countCornerWithRotation :: Set (Int, Int) -> (Int, Int) -> Int
countCornerWithRotation points point = filter (isCorner2 points point) allRotations
                                    & length

generateRotations :: Int -> [(Int, Int)]
generateRotations size = [0..size-1] & map (\s -> (size-s, s))

allRotations :: [(Int, Int)]
allRotations = [1..maxSize]
                & concatMap generateRotations

partB :: Input -> OutputB
partB points = Set.toList points
                & map (countCornerWithRotation points)
                & sum


