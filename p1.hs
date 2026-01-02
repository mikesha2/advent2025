import System.IO
import Control.Monad

splitLine :: String -> Maybe Int
splitLine [] = Nothing
splitLine (h:t)
    | h == "L" = -readMaybe t


readTxt = do
    let turns = []
    handle <- openFile "p1.txt" ReadMode
    contents <- hGetContents handle
    let lines = words contents