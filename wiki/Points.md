---
title: Points
permalink: wiki/Points/
layout: wiki
---

Some methods that should be added/are related to the Points package.
Timeplan: The affine methods will be implemented during week 5, 2010.
Yet no timeplan for the projective methods.

Affine
------

-   <s> Computing normal forms by linear algebra </s>

Computing normal forms with respect to a vanishing ideal of points
should be done by linear algebra and not by means of a Gröbner basis.
The method pointsMat in the package returns a matrix which is the
standard monomials evaluated on the input points. To obtain the normal
form from this matrix is a simple task.

-   Computing separators

Two ways to do that: Either use a combinatorial O(nm+m^2) algorithm, or
by using the matrix returned by pointsMat O(min(m,n)m^3 + nm^2). (n =
\#vars, m = \#points).

<s> Matrix method </s>

`Combinatorial method`

-   FGLM - Compute a Gröbner basis wrt to a monomial order \>\> from a
    Gröbner basis wrt to a monomial order \>'''

The FGLM algorithm is obtained by a minor change in the Points method.
Unfortunately, the FGLM method shouldn't be in the points package. Where
should it be? Two suggestions: "FGLM package" or "zero dimensional".

**Biological applications (m \<\< n)**

Use an isomorphism of rings to reduce the number of variables so that
they are less than m. Then call the pointsMat method and go back.

Projective
----------

**Projective BM-algorithm**

**Projective separators**

**Minimal degree of a non-vanishing form wrt a set of points i P(k)^n, k
finite field**
