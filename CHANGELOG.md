# Revision history for graham-number

## 0.1.1.0 -- 2026-12-18

* Asks again when an input isn't a whole number of 1 or more, instead of
  crashing or recursing forever.
* Prints the result in arrow notation (`3 ↑↑ 3 = 7625597484987`), plus a
  digit count for long results.
* The rough draft in `app/Main.hs` is now a commented walkthrough of the
  notation.

## 0.1.0.0 -- 2026-12-18

* First version: reads a base, a number of arrows and a height, and prints
  base ↑ⁿ height. A static Linux x86-64 binary is attached to the release.
