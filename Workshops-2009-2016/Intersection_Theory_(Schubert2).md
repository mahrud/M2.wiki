---
title: Intersection Theory (Schubert2)
permalink: wiki/Intersection_Theory_(Schubert2)/
layout: wiki
---

Our goal is to expand the functionality of the Schubert2 package for
working in Chow rings of algebraic varieties.

Some specific goals:

-   On Grassmannians, convert arbitrary cycles into the Schubert basis.
    (**done**)
-   Allow easier construction of morphisms between AbstractVarieties.
-   Compute Schubert cycles on arbitrary flag varieties \[hard\].
-   Build incidence correspondences of various types. (**done for pairs
    of Grassmannians**)
-   Build "forgetful maps" between comparable flag varieties (e.g. from
    flagBundle({a,b,c},E) to flagBundle({a,b+c},E))

Charley is also working on a package of examples to accompany David
Eisenbud's upcoming intersection theory book, so another goal is to
construct objects needed for various examples from that book. (**Chapter
4 is done**)

Note: changes have not yet been incorporated into the main Schubert2
package, but easily can be and will be ASAP.

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
