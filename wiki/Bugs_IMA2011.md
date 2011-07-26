---
title: Bugs IMA2011
permalink: wiki/Bugs_IMA2011/
layout: wiki
---

\[B. Barwick\] Not entirely sure that these are bugs, but the output
that I get seems unexpected.

-   Executing **ideal(1) == ZZ** returns **true** but **ideal(1\_QQ) ==
    QQ** returns an error as Macaulay2 tries to calculate **1\_QQ %
    ideal(1\_QQ)**.
-   Sometimes when performing a calculation (such as computing a
    determinant of a matrix with determinant 1) over a rational function
    field, Macaulay2 will return a fraction such as -1/-1 instead of
    simplifying this to 1. Although not technically a bug, it seems
    strange to me that Macaulay2 doesn't automatically convert this
    to 1.
-   For a rational function f in a rational function field
    frac(R\[x\_1,...,x\_n\]), using the command **support f** seems to
    return **(support numerator f)\|(support denominator f)**, which
    leads to variables potentially being repeated in the list. Of course
    this can be fixed by using **unique support f**, but I was curious
    if there was a reason for the current output being the way it is.
