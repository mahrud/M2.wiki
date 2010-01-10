---
title: Power Series
permalink: wiki/Power_Series/
layout: wiki
---

Saturday
--------

**Series**.m2 is getting going. We know we will want to create power
series from rational functions, or by inputting the general term, or by
simply inputting a few terms. After some time we decided to have two
types of precision for each series: the actual precision of the power
series \[analogous to \#significant figures for a real number\] and the
preferred display precision.

After more work it was decided that instead a power series should have a
certain amount of data "known" and also have a "growMe" function, so
that each power series knows how to increase its own precision at will
(or knows that it cannot!).

-   Keys in our Type
    1.  Polynomial (how much of the polynomial that has been computed)
    2.  ComputedDegree (highest computed degree)
    3.  MaxDegree (highest degree allowed, ZZ or infinity)
    4.  Degree (displayed degree, one less than the O)

<!-- -->

-   Operations
    1.  finishing degree is min(MaxDegree1, MaxDegree2,
        max(ComputedDegree1, ComputedDegree2))
    2.  we'll need to use something like Karatsuba Multiplication
        <http://en.wikipedia.org/wiki/Karatsuba_algorithm>

<!-- -->

-   Functions Needed
    1.  makeCompatible (make two series compatible for binary
        operations)
