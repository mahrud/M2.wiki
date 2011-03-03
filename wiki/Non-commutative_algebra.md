---
title: Non-commutative algebra
permalink: wiki/Non-commutative_algebra/
layout: wiki
---

### About non-commutative Gröbner bases

The algorithm for computing non-commutative Gröbner bases is often
referred to as the Bergman-Buchberger algorithm. It is similar to the
Buchberger algorithm, S-polynomials are constructed, reductions are
performed and when all S-polynomials are computed, we are left with a
Gröbner basis for the ideal. Some differences:

-   In general, the algorithm does not terminate.
-   A single polynomial can give rise to an S-polynomial - a so called
    self-obstruction; a^2 - b^2 gives rise to a (a^2 - b^2) - (a^2 -
    b^2) a = -ab^2 + b^2a.
-   Several S-polynomials can be constructed from a pair of polynomials;
    the pair (ababa - b^5, aba^2 - b^4) give rise to the three
    expressions

aba(ababa - b^5) - (aba^2 - b^4)baba = -abab^5 + b^5aba, (ababa -
b^5)ba^2 - abab(aba^2 - b^4) = -b^6a^2 + abab^5, and (ababa - b^5)a -
ab(aba^2 - b^4) = -b^5a + ab^5.

### Issues

-   Representation of monomials and polynomials.
-   Can we reuse code from commutative algebra?
-   Should we allow inhomogeneous input?
-   Which orderings should be allowed?

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
