# graham-number

A small Haskell program that computes [Knuth's up-arrow notation](https://en.wikipedia.org/wiki/Knuth%27s_up-arrow_notation)
exactly, using arbitrary-precision `Integer`s. Graham's number is built
out of up-arrows, which is where the name comes from. The program can't
print Graham's number itself, and neither can anything else: the number
has far more digits than there are atoms in the observable universe.

## What it computes

You give it a base `a`, a number of arrows `n` and a height `b`. It prints
`a ↑ⁿ b`:

| arrows | notation | meaning |
|---|---|---|
| 1 | `a ↑ b` | `a^b`, plain exponentiation |
| 2 | `a ↑↑ b` | a tower of `b` copies of `a`: `a^(a^(…^a))` |
| n | `a ↑ⁿ b` | `a ↑ⁿ⁻¹ (a ↑ⁿ (b−1))`, with `a ↑ⁿ 1 = a` |

Graham's number starts from `g₁ = 3 ↑↑↑↑ 3`. Each next step uses the
previous result as the number of arrows: `gₖ₊₁ = 3 ↑^(gₖ) 3`. Graham's
number is `g₆₄`.

## Download

A statically linked Linux x86-64 binary is on the
[Releases](https://github.com/guhhammer/graham-number/releases) page. It needs no Haskell toolchain and no
extra libraries.

```sh
sha256sum -c graham-number-0.1.1.0-linux-x86_64.sha256
chmod +x graham-number-0.1.1.0-linux-x86_64
./graham-number-0.1.1.0-linux-x86_64
```

## Build from source

You need GHC 9.6 (the cabal file pins `base` 4.18) and cabal:

```sh
cabal run graham-number
```

Plain GHC works too, without cabal:

```sh
ghc -O app/Main.hs -o graham-number
```

## Usage

The program asks for three whole numbers of 1 or more, one per line, and
asks again if an answer isn't one:

```
$ ./graham-number
Knuth's up-arrow notation: a ↑ⁿ b
Enter base:
3
Enter number of arrows:
2
Enter height:
3
3 ↑↑ 3 = 7625597484987
```

Results longer than 20 digits also get a digit count.

Some more results:

| base | arrows | height | result |
|---|---|---|---|
| 5 | 1 | 3 | 125 |
| 2 | 2 | 3 | 16 |
| 2 | 3 | 3 | 65536 |
| 2 | 2 | 5 | `2^65536`, a number with 19,729 digits |

## Be careful

- **The results get huge very quickly.** `3 ↑↑ 4` has about 3.6 trillion
  digits, and `2 ↑↑↑↑ 3` is far bigger than that. Inputs like these run
  until memory runs out. Press `Ctrl+C` to stop.
- **Every input must be 1 or more.** Below that the recursion can skip
  its stopping cases and never end, so the program asks again instead.

## The rough draft

`app/Main.hs` keeps the first sketch of the idea as a commented walkthrough.
It goes through the three rules of the notation one at a time and explains
why the draft's wrapper, which added 1 to the arrow count, was dropped. Then
`graham_number` shows the final version, with 2 ↑↑ 3 worked out step by
step. Start there if you want to see how the recursion works.

## License

MIT, see [LICENSE](LICENSE).
