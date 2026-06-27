myNext :: Int -> Int
myAreYouNeg :: Int -> Bool
myMakeMeAbs :: Int -> Int
myWhoAreTheLittle :: Int -> Int -> Int
myWhoAreTheBest :: Int -> Int -> Int
myGroupMe :: a -> b -> (a, b)
myGroupMeMore :: a -> b -> c -> (a, b, c)
myPrems :: (a, b) -> a
myScd :: (a, b) -> b
myChangeMe :: (a, b) -> (b, a)
myBigBrain :: [a] -> a
myCutHead :: [a] -> [a]
myCountMe :: [a] -> Int
myAtIndex :: [a] -> Int -> a
mySlice :: Int -> [a] -> [a]
myLetMeGo :: Int -> [a] -> [a]
myAddMe :: [a] -> [a] -> [a]
myUpsideDown :: [a] -> [a]
myWithoutMe :: [a] -> [a]
myEnd :: [a] -> a
myListZipper :: [a] -> [b] -> [(a, b)]
myApplyEvery :: (a -> b) -> [a] -> [b]
myJustTheTruth :: (a -> Bool) -> [a] -> [a]
myBeautifulSort :: (a -> a -> Bool) -> [a] -> [a]


myNext x = x + 1
myAreYouNeg x = x < 0
myMakeMeAbs x = if x >= 0 then x else -x
myWhoAreTheLittle x y = if x > y then y else x
myWhoAreTheBest x y = if x > y then x else y
myGroupMe x y = (x, y)
myGroupMeMore x y z = (x, y, z)
myPrems (x, y) = x
myScd (x, y) = y
myChangeMe (x, y) = (y, x)

myBigBrain [] = error "La liste est vide !"
myBigBrain (x:xs) = x

myCutHead [] = error "La liste est vide !"
myCutHead (x:xs) = xs

myCountMe [] = 0
myCountMe (_:xs) = 1 + myCountMe xs

myAtIndex _ n | n < 0 = error "Index négatif"
myAtIndex [] _ = error "Index trop grand"
myAtIndex (x:xs) 0 = x
myAtIndex (x:xs) n = myAtIndex xs (n - 1)

mySlice _ [] = []
mySlice 0 _ = []
mySlice n (x:xs) = x : mySlice (n - 1) xs

myLetMeGo _ [] = []
myLetMeGo 0 (x:xs) = (x:xs)
myLetMeGo n (x:xs) = myLetMeGo (n - 1) xs

myAddMe [] ys = ys
myAddMe (x:xs) ys = x : myAddMe xs ys

myUpsideDown [] = []
myUpsideDown xs = go xs []
   where
   go :: [a] -> [a] -> [a]
   go []     ys = ys
   go (x:xs) ys = go xs (x:ys)

myWithoutMe [] = error "La liste est vide !"
myWithoutMe [x] = []
myWithoutMe (x:xs) = x : (myWithoutMe xs)

myEnd [] = error "La liste est vide !"
myEnd [x] = x
myEnd (_:xs) = myEnd xs

myListZipper [] [] = []
myListZipper (x:xs) (y:ys) = (x, y) : myListZipper xs ys

myApplyEvery _ [] = []
myApplyEvery f (x:xs) = f x : myApplyEvery f xs

myJustTheTruth _ [] = []
myJustTheTruth f (x:xs) 
    | f x       = x : myJustTheTruth f xs
    | otherwise = myJustTheTruth f xs

myBeautifulSort _ [] = []
myBeautifulSort f (x:xs) = insert f x (myBeautifulSort f xs)
  where
    insert :: (a -> a -> Bool) -> a -> [a] -> [a]
    insert _ y [] = [y]
    insert pred y (z:zs)
      | pred y z  = z : insert pred y zs
      | otherwise = y : z : zs
