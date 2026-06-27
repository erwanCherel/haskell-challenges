myAreYouHere :: Eq a => a -> [a] -> Bool
mySecureDiv :: Int -> Int -> Maybe Int
mySecureAtIndex :: [a] -> Int -> Maybe a
mySecureNext :: Maybe Int -> Maybe Int
myLookMe :: Eq a => a -> [(a, b)] -> Maybe b
secureDo :: (a -> b -> c) -> Maybe a -> Maybe b -> Maybe c
printMyBox :: Int -> IO ()

myAreYouHere _ [] = False
myAreYouHere x (y:ys)
  | x == y    = True
  | otherwise = myAreYouHere x ys

mySecureDiv _ 0 = Nothing
mySecureDiv x y = Just (x `div` y)

mySecureAtIndex [] _ = Nothing
mySecureAtIndex (x:xs) n
  | n < 0     = Nothing
  | n == 0    = Just x
  | otherwise = mySecureAtIndex xs (n - 1)

mySecureNext = fmap (+1)

myLookMe _ [] = Nothing
myLookMe x ((key, val):xs)
  | x == key  = Just val
  | otherwise = myLookMe x xs

secureDo f (Just x) (Just y) = Just (f x y)
secureDo _ _ _ = Nothing

printMyBox n
  | n <= 0    = return ()
  | n == 1    = putStrLn "++"
  | otherwise = do
      putStrLn topLine
      mapM_ putStrLn (replicate (n - 2) middleLine)
      putStrLn topLine
  where
    topLine = "+" ++ replicate (n * 2 - 2) '-' ++ "+"
    middleLine = "|" ++ replicate (n * 2 - 2) ' ' ++ "|"