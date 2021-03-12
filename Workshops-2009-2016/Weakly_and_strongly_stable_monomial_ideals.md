---
title: Weakly and strongly stable monomial ideals
permalink: wiki/Weakly_and_strongly_stable_monomial_ideals/
layout: wiki
---

This group will need to discuss, as many others, what to focus on. Here
are two possible directions (maybe both or others can be pursued).

(Dennis) Develop an algorithm (in Macaulay2) which will list all
saturated strongly stable (Borel fixed) ideals in a polynomial ring with
a given number of variables which have a fixed Hilbert polynomial. The
goal would be to streamline this work and develop it into a package with
other features.

The algorithm is basically finished but should be cleaned up some and
documented. I would like more features.

------------------------------------------------------------------------

(Jason) Certain monomial ideals have nice properties which might allow
you to get at betti numbers, regularity, etc. without computing a full
resolution. First I'll be implementing commands for recognizing weakly
stable, stable, and strongly stable monomial ideals. (isBorel has
already been implemented.) Here are the immediate methods to be
implemented:

Update: The algorithms implemented so far do not have any computational
advantage over the built-in methods so this project has been suspended.
wsRegularity works correctly but sadly does not compare with the built
in regularity function.

------------------------------------------------------------------------

~~isWeaklyStable~~ - implemented

isStable - maybe soon

isStronglyStable/isBorel (Current isBorel is really isStronglyStable)

Helper methods:

~~maxVar~~ - implemented

------------------------------------------------------------------------

~~Regularity-for-weakly-stable-monomial-ideals~~ - Implemented, but very
slow. This appears to be a poor way of computing regularity as computing
the correction term in Caviglia's Theorem is computationally expensive.

finding/checking filter regular sequences? - There may still be hope for
this.

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
