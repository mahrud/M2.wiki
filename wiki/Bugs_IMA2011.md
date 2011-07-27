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

Seg. Faults
-----------

-   Executing the command **indices** on some matrices (perhaps those
    which use all possible indices?) seems to cause a seg-fault in the
    M2-1.4 stable release (I've tested this on both a Linux box and a
    Cygwin/WinXP box). Examples: These cause seg-faults:

<!-- -->

    R = QQ[x..z]; indices matrix {{x,y,z}}

    indices matrix {{1}}

    R = QQ[x]; indices matrix {{x}}

but these do not:

    R = QQ[x..z]; indices matrix{{x}}, indices matrix{{x,y}}, indices matrix{{x,z}}, indices matrix{{y,z}}

Can someone test this on the compiled trunk?

\[Jan Verschelde\] Entering a polynomial like "+1\*x" fails in M2.

    R = CC[x]; p = +1*x

This gives an error "no method for prefix operator + applied to object
-- x (of class R)"

SVD on degenerate cases
-----------------------

SVD doesn't work on a matrix whose target and/or source has dimension 0.

    i7 : M = map(RR^1, RR^0, 0)

    o7 = 0

                    1
    o7 : Matrix RR    <--- 0
                  53

    i8 : SVD M
    stdio:8:1:(3): error: expected a matrix with positive dimensions
