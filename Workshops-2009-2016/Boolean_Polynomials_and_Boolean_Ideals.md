---
title: Boolean Polynomials and Boolean Ideals
permalink: wiki/Boolean_Polynomials_and_Boolean_Ideals/
layout: wiki
---

Results
-------

We finished a fast implementation of Buchberger's algorithm for
polynomials in the Boolean ring in lexicographic order. The function
**gbBoolean** is available after loading the package **BooleanGB** (in
trunk, will soon be in 1.3.1.2).

After installing the package, the documentation is available: viewHelp
BooleanGB and viewHelp gbBoolean.

We have several unit tests testing the code for correctness and
benchmarking tests. Our implementation is about as fast or faster than
the current M2 implementations (in the base ring and quotient ring, in
gRevLex and Lex, with and without Sugar). We have some examples that
take 20 seconds in M2 (or much much longer if you chose the wrong
algorithm), but less than 1 second with gbBoolean. We tried this
particular example in PolyBoRi and it ran out of memory.

As future work we plan to implement the Sugar strategy and improve the
gRevLex order.

Progress
--------

[BooleanGB on MSRI2010
wiki](http://wiki.macaulay2.com/Macaulay2/index.php?title=Reverse_engineering_polynomial_dynamical_systems_using_Groebner_fans,_especially_addressing_issue_of_memory_leaking_---_Boolean_GB)

We are continuing work on a Gröbner basis algorithm for Boolean
polynomials over the Boolean ring ZZ/2. The top-level M2 code that we
finished at the MSRI workshop runs, but is slow. Franziska translated
the code to C++ code which is fast. The C++ code is in the engine of the
main svn branch. The command is gbBoolean I, I an ideal (or gbBool for
documentation).

Currently, the only order implemented is the Lex ordering. In general,
gbBoolean is faster than the implemented M2 gb command for the quotient
ring ZZ/2\[X\]/FP where FP is the ideal of field polynomials, x^2-x
using the Lex ordering.

However, Grevlex ordering using the quotient ring is much faster. Since
we cannot compare gbBoolean with Grevlex, we can compare by first
computing the Grevlex GB in the quotient ideal, then lift to the Lex
ring, then compute another GB. (or we could try a Groebner walk to
convert to Lex or homogenize and use Hilbert function). In this case, if
our zero dimensional ideal has a small number of points, gbBoolean is
slower. Here is an example where the ideal has 288 points and gbBoolean
is faster in all cases.

Example: Shidoku is a 4x4 variation of 9x9 Sudoku. The rules of the game
are easily written as a system of Boolean equations. If enough initial
clues are given with the constraints, there will be one solution to the
puzzle. If no initial clues are given, then there are exactly 288
distinct 4x4 Shidoku boards. Timings:

-   gbBoolean takes 10 seconds to compute a Lex GB for the Shidoku
    ideal.
-   gb on the quotient ideal with Lex takes 218 seconds! If we use a
    sugarless algorithm, it only takes 21 seconds.
-   gb on the quotient ideal with Grevlex takes .07 seconds (sugarless),
    but then converting to Lex takes 11 seconds.

In all cases, gbBoolean is faster to compute a Lex GB.

Our plan:

-   Implementing a Grevlex ordering on BRPs (Bitwise representation of
    polynomials) is considerably more expensive than Lex. We will do
    this and compare the timings for gbBoolean and hope the ordering
    will speed up the GB computations.

<!-- -->

-   Implement more criteria for eliminating useless pairs.

<!-- -->

-   Compare timings for gbBoolean with Grevlex and compare timings on
    ideals with a small number of points.

<!-- -->

-   Explore other computations using BRPs

<!-- -->

-   Implement Sugar Strategy

<!-- -->

-   Expand the number of variables available

Run Time Results
----------------

We have a 4\*4 sudoku which we use for benchmarking (with 0 clues). This
system has 64 variables.

-   gbBoolean ~~10 seconds~~ ~~3.7 seconds!~~ 2.9 seconds
-   same problem over QQ: 7 + 0 seconds for gRevLex, substituting into
    Lex, and gb Lex
-   same problem over QQ: ran out of memory in Lex
-   base ring with regular sugar: Lex 2.1 seconds, gRevLex 1.8 seconds
-   base ring sugarless: grevlex 4 + 7 seconds, lex 21
-   in Quotient ring with Algorithm=\>Sugarless: grevlex 4+13, lex 20
    seconds

**How can we beat Sugar?**

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
