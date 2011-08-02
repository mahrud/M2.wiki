---
title: Posets (IMA2011)
permalink: wiki/Posets_(IMA2011)/
layout: wiki
---

### Useful links

-   [Function list for Stembridge's Posets
    Package](http://www.math.lsa.umich.edu/~jrs/software/posetshelp.html)
-   [Curtis-Green
    package](http://www.haverford.edu/math/cgreene/posets.html)
-   [Stanley's Enumerative Combinatorics, Volume
    1](http://www-math.mit.edu/~rstan/ec/ec1/)

### To do list

-   Poset Isomorphism. Let P and P' be posets. A few ideas are:
    -   Look at how Stembridge does it (very similar to Nauty)
    -   run Nauty isomorphism on Hasse diagrams P,P' to test possibility
    -   find chains of P,P', throw out if \# and sizes of chains not
        equal.
    -   using chains, create hash tables H,H' for p in P and p' in P'
        with {p=\>position of p in chains)} and {p'=\>position of p' in
        chains)}, throw out if size/content not equal.
    -   test isomorphism of graphs with conditions that p-\>p' only
        considered if H\#p===H'\#p'.
-   Check [Function list for Stembridge's Posets
    Package](http://www.math.lsa.umich.edu/~jrs/software/posetshelp.html)
    -   autgroup, strongConnComp
-   cellularResolution - up to sign function
-   (28. July 2011) Dumitru Stamate asked for a GAP\<-\>M2 conversion
    for posets.

### Enumerations

-   ~~partitionLattice~~, nonCrossingPartitionLattice,
    nonCrossingPairingLattice (Gwyn)
-   (28. July 2011) Zach Teitler asked for the ~~intersection lattice of
    a hyperplane arrangement.~~ clean-up, tests, document, subspace
    arrangement lattice (Gwyn)
-   (29. July 2011) Zach Teitler asked for the minimal building sets of
    an intersection lattice (indecomposible elements) and tests for
    isIndecomposible.

### Improve code

-   lcmLattice

### To Clean, test, and document

-   everything!

### Suggestions

From Vic Reiner on 26. July 2011 for Posets package:

-   ~~all linear extensions of P~~
-   the Greene-Kleitman partition \\lambda(P)
-   ~~compute the rank-generating-function if ranked~~
-   implement simplicial maps
-   cup products, cohomology operations (Posets or simplicial complexes)
-   better algorithms for clique complexes of graphs
-   Hibi ring and P-partition ring
-   given a graph, identify if it is a comparability graph
-   examine [Curtis-Green
    package](http://www.haverford.edu/math/cgreene/posets.html) for
    additional Poset libraries

### Simplicial Complexes Plus

-   Integral homology via GAP interface

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)
