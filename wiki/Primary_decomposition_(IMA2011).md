---
title: Primary decomposition (IMA2011)
permalink: wiki/Primary_decomposition_(IMA2011)/
layout: wiki
---

### Goal

(Re?)implement the GTZ primary decomposition algorithm in Macaulay2, so
that Macaulay2 is roughly the same speed as Singular.

All code is found in the repository for this workshop, in the
PrimaryDecomposition directory.

### To Do List

-   <s>Use reduction modulo an ideal instead of passing to a quotient
    ring in the zero dimensional case.</s>

<!-- -->

-   <s>Make sure we only change coordinates after a failed check of zero
    dimensional general position.</s>
    -   <s>Put back in the change of coordinates if ideal is not in
        general position.</s>

<!-- -->

-   Minimize number of eliminates done, potentially by rewriting how one
    computes the 'minimal polynomial' in the zero dimensional case.

<!-- -->

-   Mike: Implement factorizing Grobner bases. (in the engine?) In
    particular, make Franzi's example work!

<!-- -->

-   <s>Method for quickly computing gb in lex order using hilbert hint.
    Steps include: </s>
    -   gb in grevlex
    -   homogenize gb
    -   poincare
    -   gb of homogenized ideal in lex with hilbert hint
    -   dehomogenize
    -   forceGB

<!-- -->

-   New isPrimary command using isPrimaryZeroDim, and rename
    isPrimaryZeroDim to actually describe the behavior.

<!-- -->

-   <s>Generalized quick GB command</s>

<!-- -->

-   <s>Carry around the independent set after splitting the ideal?</s>

<!-- -->

-   Look at the saturation code to see if that may be improved.

<!-- -->

-   Look at the code that finds the separators to see if that may be
    improved.

<!-- -->

-   <s>Trace through an example in M2 and Singular in parallel to see
    where optimizations can be made.</s> (factorizable gb might be one
    option)

<!-- -->

-   Find a way around computing a GB or independent sets at the
    beginning so that we can handle Franzi's example in M2

<!-- -->

-   Construct reasonable examples (in the minute range) for testing

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)

I (Franzi) would like to implement [Primary Decomposition via
GTZ](http://www.math.uiuc.edu/Macaulay2/dev/projects/primary-decomposition).

Frank et al have implemented GTZ and GTZ with GenPos
(trunk/Macaulay2/packages/PrimaryDecomposition), it's working but slow.

-   [GTZ paper from
    1988](http://www.math.vt.edu/people/fhinkel/science.pdf)
