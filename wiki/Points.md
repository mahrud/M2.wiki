---
title: Points
permalink: wiki/Points/
layout: wiki
---

Some methods that should be added/are related to the Points package. The
working name of the package is PointsNew.

Timeplan: Work will be performed once a month on average.

Week 5 2010 add FGLM and both separators. Result: added FGLM and one
separator algorithm.

Week 9 2010 add full assertions for FGLM, perform the ring maps for the
biological apps.

Week 14 2010: Adding the remaining separators algorithm for affine
points and the separator algorithm for projective points.

Affine
------

-   <s> Computing normal forms by linear algebra </s>

Computing normal forms with respect to a vanishing ideal of points
should be done by linear algebra and not by means of a Gröbner basis.
The method pointsMat in the package returns a matrix which is the
standard monomials evaluated on the input points.

-   Computing separators

Two ways to do that: Either use a combinatorial O(nm+m^2) algorithm, or
by <s> using the matrix returned by pointsMat </s> O(min(m,n)m^3 +
nm^2). (n = \#vars, m = \#points).

-   <s> FGLM - Compute a Gröbner basis wrt to a monomial order \>\> from
    a Gröbner basis wrt to a monomial order \> </s> ''

The FGLM method shouldn't be in the points package. Where should it be?
Two suggestions. Either move the FGLM method to a new package called
"FGLM", or rename the Points package to "zero dimensional". The drawback
of the latter is that projective points does not fit (perhaps "Zero
dimensional proj/aff".

**Biological applications (m \<\< n)**

Use an isomorphism of rings to reduce the number of variables so that
they are less than m. Then call the pointsMat method and go back.

Projective
----------

**Projective BM-algorithm**

**Projective separators**

**Minimal degree of a non-vanishing form wrt a set of points i P(k)^n, k
finite field**
