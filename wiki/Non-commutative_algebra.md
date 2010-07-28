---
title: Non-commutative algebra
permalink: wiki/Non-commutative_algebra/
layout: wiki
---

Non commutative algebra
-----------------------

### Issues

Representation of monomials and polynomials. Can we reuse code from
commutative algebra? Should we allow inhomogeneous input? Which
orderings should be allowed?

About non-commutative Gröbner bases
-----------------------------------

The algorithm is similar to the Buchberger algorithm, S-polynomials are
constructed, reduction is performed and the algorithm terminates when
all S-polynomials are computed. Some differences:

-   In general, the algorithm does not terminate.
-   A single polynomial can give rise to an S-polynomial.

Example: a^2 - b^2 give rise to a (a^2 - b^2) - (a^2 - b^2) a = -ab^2 +
b^2a.

-   Several S-polynomials can be constructed from a pair of polynomials.

Example: ababa - b^5, aba^2 - b^4 gives rise to aba(ababa - b^5) -
(aba^2 - b^4)baba = -abab^5 + b^5aba (ababa - b^5)ba^2 - abab(aba^2 -
b^4) = -b^6a^2 + abab^5 (ababa - b^5)a - ab(aba^2 - b^4) = -b^5a + ab^5
