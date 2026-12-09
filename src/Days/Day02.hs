module Days.Day02 (runDay) where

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
import Control.Applicative ((<|>))
import Data.Ord (comparing)
{- ORMOLU_ENABLE -}


shifts = Map.fromList [
    ('r', Map.fromList [('r', 6), ('o', 1), ('y', 2), ('g', 3), ('b', 4), ('v', 5)]),
    ('o', Map.fromList [('r', 5), ('o', 6), ('y', 1), ('g', 2), ('b', 3), ('v', 4)]),
    ('y', Map.fromList [('r', 4), ('o', 5), ('y', 6), ('g', 1), ('b', 2), ('v', 3)]),
    ('g', Map.fromList [('r', 3), ('o', 4), ('y', 5), ('g', 6), ('b', 1), ('v', 2)]),
    ('b', Map.fromList [('r', 2), ('o', 3), ('y', 4), ('g', 5), ('b', 6), ('v', 1)]),
    ('v', Map.fromList [('r', 1), ('o', 2), ('y', 3), ('g', 4), ('b', 5), ('v', 6)])
    ]

runDay :: R.Day
runDay = R.runDay inputParser partA partB

------------ PARSER ------------
inputParser :: Parser Input
inputParser = manyTill anyChar (endOfLine <|> endOfInput)

------------ TYPES ------------
type Input = [Char]

type OutputA = Int

type OutputB = Void


cost :: Char -> Char -> Int
cost from to = (shifts Map.! from) Map.! to



------------ PART A ------------
-- partA :: Input -> OutputA
partA input = sum steps
    where
        inputPairs = ('r', head input) : zip input (drop 1 input)
        steps = map (uncurry cost) inputPairs


------------ PART B ------------


listFromFreq :: Map Char Int -> Char -> [Char]
listFromFreq m c = replicate (Map.findWithDefault 0 c m) c


-- partB :: Input -> OutputB
partB input = partA newOrder
    where
        m = U.freq input
        newOrder = (listFromFreq m 'r') ++ 
            (listFromFreq m 'v') ++
            (listFromFreq m 'b') ++
            (listFromFreq m 'g') ++
            (listFromFreq m 'y') ++
            (listFromFreq m 'o') 
