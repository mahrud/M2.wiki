---
title: Zero Dimensional
permalink: wiki/Zero_Dimensional/
layout: wiki
---

This is work continued on the points package from the MSRI 2010
workshop.

The points package has a straight forward implementation of the
BM-algorithm in the affine case.

-   <s> BM-algorithm naive</s>

Already done by other authors.

-   BM-algorithm fast

Among other thinds, an isomorphism of rings to reduce the number of
variables so that they are less than m.

-   <s> Computing normal forms by linear algebra </s>

Computing normal forms with respect to a vanishing ideal of points
should be done by linear algebra and not by means of a Gröbner basis.
The method pointsMat in the package returns a matrix which is the
standard monomials evaluated on the input points.

-   <s> Computing separators - naive </s>

<!-- -->

-   Computing separators fast

<!-- -->

-   <s> FGLM - Compute a Gröbner basis wrt to a monomial order \>\> from
    a Gröbner basis wrt to a monomial order \> naive </s>''

<!-- -->

-   FGLM - Compute a Gröbner basis wrt to a monomial order \>\> from a
    Gröbner basis wrt to a monomial order \> fast''

To get the fast implementation of the FGLM - algorithm, we need

-   <s> Border basis algorithm naive </s>

<!-- -->

-   Border basis algorithm fast

Projective points, perhaps in the points package
------------------------------------------------

**Projective BM-algorithm**

**Projective separators**

**Minimal degree of a non-vanishing form wrt a set of points i P(k)^n, k
finite field**

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
