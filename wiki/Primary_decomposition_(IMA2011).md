---
title: Primary decomposition (IMA2011)
permalink: wiki/Primary_decomposition_(IMA2011)/
layout: wiki
---

In the time before the workshop, the group should discuss a few key
ideas/goals/questions.

-   \[7Jul2011\] status of the package = ?

### To Do List

-   \[S\]Use reduction modulo an ideal instead of passing to a quotient
    ring in the zero dimensional case.\[/S\]

<!-- -->

-   Make sure we only change coordinates after a failed check of zero
    dimensional general position.
    -   Put back in the change of coordinates if ideal is not in general
        position.

<!-- -->

-   Minimize number of eliminates done, potentially by rewriting how one
    computes the 'minimal polynomial' in the zero dimensional case.

<!-- -->

-   Method for quickly computing gb in lex order using hilbert hint.
    Steps include:
    -   gb in grevlex
    -   homogenize gb
    -   poincare
    -   gb of homogenized ideal in lex with hilbert hint
    -   dehomogenize
    -   forceGB

<!-- -->

-   Look at the saturation code to see if that may be improved.

<!-- -->

-   Look at the code that finds the separators to see if that may be
    improved.

<!-- -->

-   Trace through an example in M2 and Singular in parallel to see where
    optimizations can be made.

<!-- -->

-   Find a way around computing a GB or independent sets at the
    beginning so that we can handle Franzi's example in M2

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)

I (Franzi) would like to implement [Primary Decomposition via
GTZ](http://www.math.uiuc.edu/Macaulay2/dev/projects/primary-decomposition).

Frank et al have implemented GTZ and GTZ with GenPos
(trunk/Macaulay2/packages/PrimaryDecomposition), it's working but slow.

-   get package to run under 1.4
-   run existing tests
-   code review
-   identify parts that can be speed up
-   [GTZ paper from
    1988](http://www.math.vt.edu/people/fhinkel/science.pdf)
