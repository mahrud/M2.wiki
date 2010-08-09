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
    (2010-08-09).
-   Extend all methods to correctly handle linearity spaces
    (2010-08-09).

**Future:**

-   Correctly deal with alternative paths for lrs or cdd
-   Add GMP options?
-   Add documentation.
-   Debug, debug, debug!
