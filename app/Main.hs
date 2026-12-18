{-# LANGUAGE BangPatterns #-}
module Main (main) where

--graham a _ 1 = a
--graham a 1 b = a ^ b

--graham a n_arrow b = graham a (n_arrow-1) (graham a n_arrow (b-1))

--graham_number :: Integer -> Int -> Integer -> Integer
-- P.S.: stop condition is at 1, so n_arrows+1 is the desired output for n.
--graham_number = \a n_arrows b -> graham a (n_arrows+1) b


graham_number :: Integer -> Int -> Integer -> Integer
graham_number a 1 b = a ^ b
graham_number a n 1 = a
graham_number a n b =
    let !previous = graham_number a n (b - 1)
    in graham_number a (n - 1) previous

main :: IO ()
main = do
    putStrLn "Enter base:"
    a <- readLn :: IO Integer

    putStrLn "Enter number of arrows:"
    n <- readLn :: IO Int

    putStrLn "Enter height:"
    b <- readLn :: IO Integer

    let x = graham_number a n b
    print x
