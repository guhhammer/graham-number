{-# LANGUAGE BangPatterns #-}
{-|
Knuth's up-arrow notation, the building block of Graham's number.

Each extra arrow repeats the operation one level below it:

  * one arrow is exponentiation:    @a ↑ b  = a^b@
  * two arrows repeat one arrow:    @a ↑↑ b = a ↑ (a ↑ (… ↑ a))@, with @b@ copies of @a@
  * @n@ arrows repeat @n-1@ arrows:   @a ↑ⁿ b = a ↑ⁿ⁻¹ (a ↑ⁿ (b-1))@

Graham's number starts from @g1 = 3 ↑↑↑↑ 3@. Each next step uses the
previous result as its number of arrows, @g(k+1) = 3 ↑^(gk) 3@, and
Graham's number is @g64@. This program computes @a ↑ⁿ b@ exactly, but
even @g1@ is far out of reach of any computer.
-}
module Main (main) where

-- ---------------------------------------------------------------------
-- The rough draft
-- ---------------------------------------------------------------------
--
-- This is the first sketch of the idea, kept for the record. It is the
-- whole notation written as three rules, tried from top to bottom:
--
-- Rule 1: a tower of height 1 is just the base, whatever the arrows.
--
--     graham a _ 1 = a                       -- a ↑ⁿ 1 = a
--
-- Rule 2: one arrow is ordinary exponentiation.
--
--     graham a 1 b = a ^ b                   -- a ↑ b = a^b
--
-- Rule 3: n arrows unfold into n-1 arrows. To build a ↑ⁿ b, first build
-- the tower one level shorter, a ↑ⁿ (b-1), then put it on the right of
-- a ↑ⁿ⁻¹. Each call either keeps the arrows and lowers the height, or
-- lowers the arrows, so starting from 1 or more it always ends on rule 1
-- or rule 2.
--
--     graham a n_arrow b = graham a (n_arrow-1) (graham a n_arrow (b-1))
--
-- The draft then wrapped it, adding 1 to the arrow count, because "the
-- stop condition is at 1":
--
--     graham_number :: Integer -> Int -> Integer -> Integer
--     graham_number = \a n_arrows b -> graham a (n_arrows+1) b
--
-- With that wrapper, typing 1 arrow meant two (a ↑↑ b). The final version
-- below drops it: the number you type is the number of arrows, so 1 is
-- plain exponentiation, just as in rule 2.

-- ---------------------------------------------------------------------
-- The final version
-- ---------------------------------------------------------------------

-- | @graham_number a n b@ is @a ↑ⁿ b@: base @a@, @n@ arrows, height @b@.
--
-- The same three rules as the draft. For example, 2 ↑↑ 3 unfolds like this:
--
-- @
-- 2 ↑↑ 3 = 2 ↑ (2 ↑↑ 2)          -- rule 3
--        = 2 ↑ (2 ↑ (2 ↑↑ 1))    -- rule 3 again
--        = 2 ↑ (2 ↑ 2)           -- rule 1: 2 ↑↑ 1 = 2
--        = 2 ↑ 4                 -- rule 2
--        = 16                    -- rule 2
-- @
--
-- All three inputs must be at least 1. With a height or arrow count below
-- 1 the recursion steps past the stopping cases and never ends; with a
-- base below 1 a later step can produce a height of 0 (0 ↑↑↑ 2 = 0 ↑↑ 0)
-- or a negative exponent.
graham_number :: Integer -> Int -> Integer -> Integer
graham_number a 1 b = a ^ b                       -- rule 2
graham_number a _ 1 = a                           -- rule 1
graham_number a n b =                             -- rule 3
    -- The bang (!) evaluates the shorter tower before it is passed on.
    -- The next call's pattern match would force it anyway, so here it
    -- mainly makes the order of evaluation explicit.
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
