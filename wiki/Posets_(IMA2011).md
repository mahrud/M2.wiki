---
title: Posets (IMA2011)
permalink: wiki/Posets_(IMA2011)/
layout: wiki
---

### Useful links

-   [Function list for Stembridge's Posets
    Package](http://www.math.lsa.umich.edu/~jrs/software/posetshelp.html)
-   [Curtis Greene
    package](http://www.haverford.edu/math/cgreene/posets.html)
-   [Stanley's Enumerative Combinatorics, Volume
    1](http://www-math.mit.edu/~rstan/ec/ec1/)

### David's to do list

-   Speed-ups: openInterval, augmentMatrix both create posets twice;
    divisorPoset(ZZ), monomialPoset should build the matrix
-   Do comparabilityGraph, incomparabilityGraph, and hasseDiagram need
    the GroundSet mapped to integers?
-   For all enumerated/derived posets, add precomputed easy properties.
    (E.g., chain's are graded and ranked with an easy ranking
    functions.)
-   Add nice operators (e.g., == should check isomorphism; \* should be
    product)
-   (28. July 2011) Dumitru Stamate asked for a GAP\<-\>M2 conversion
    for posets.
-   <b>Poset Isomorphism </b>: Let P and P' be posets. A few ideas are:
    -   Look at how Stembridge does it (very similar to Nauty)
    -   run Nauty isomorphism on Hasse diagrams P,P' to test possibility
    -   find chains of P,P', throw out if \# and sizes of chains not
        equal.
    -   using chains, create hash tables H,H' for p in P and p' in P'
        with {p=\>position of p in chains)} and {p'=\>position of p' in
        chains)}, throw out if size/content not equal.
    -   test isomorphism of graphs with conditions that p-\>p' only
        considered if H\#p===H'\#p'.
-   Write tests and documentation

### Gwyn's to do list

-   ~~partitionLattice~~, nonCrossingPartitionLattice,
    nonCrossingPairingLattice
-   (28. July 2011) Zach Teitler asked for the ~~intersection lattice of
    a hyperplane arrangement~~ and subspace arrangement lattice
-   (29. July 2011) Zach Teitler asked for the minimal building sets of
    an intersection lattice (indecomposible elements) and tests for
    isIndecomposible.
-   Write tests and documentation

### Suggestions

From Vic Reiner on 26. July 2011 for:

-   Posets:
    -   ~~all linear extensions of P~~
    -   ~~compute the rank-generating-function if ranked~~
    -   the Greene-Kleitman partition \\lambda(P)
    -   Hibi ring and P-partition ring
    -   given a graph, identify if it is a comparability graph
    -   examine [Curtis Greene
        package](http://www.haverford.edu/math/cgreene/posets.html) for
        additional Poset libraries
-   SimplicialComplexesPlus:
    -   implement simplicial maps
    -   cup products, cohomology operations (Posets or simplicial
        complexes)
    -   better algorithms for clique complexes of graphs

### Simplicial Complexes Plus

-   Integral homology via GAP interface

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)
