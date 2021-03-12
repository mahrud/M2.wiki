---
title: FourierMotzkin
permalink: wiki/FourierMotzkin/
layout: wiki
---

**Goal**: Add an optional interface into the existing *FourierMotzkin*
package to both
[lrs](http://cgm.cs.mcgill.ca/~avis/C/lrslib/lrslib.html) and
[cdd](http://www.ifor.math.ethz.ch/~fukuda/cdd_home/cdd.html).

**Progress**:

-   Created methods for generating appropriately formatted input and
    output files (2010-08-08).
-   Created several test examples (2010-08-08).
-   Found some examples for which cdd gives incorrect output
    (2010-08-09); we now understand these errors as arising from
    floating point calculations.
-   Extended all methods to correctly handle linearity spaces
    (2010-08-09).
-   Added exact methods for both lrs and cdd (called glrs and gcdd)
    (2010-08-10).
-   Requested that both lrs and cdd be added to the programs included
    with Macaulay2 (2010-08-11).
-   Incorporated changes into FourierMotzkin package (2010-08-11,
    08-12).
-   Found a bug in the method (lift,RR,QQ); (2010-08-11).
-   Suppressed the console output (2010-08-12).
-   Added more tests (2010-08-12).
-   Added new documentation (2010-08-12).
-   Added new comments to package file (2010-08-12).

**Future:**

-   Streamline code.
-   Debug, debug, debug!

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
