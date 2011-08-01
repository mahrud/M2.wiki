---
title: Posets (IMA2011)
permalink: wiki/Posets_(IMA2011)/
layout: wiki
---

### To do list

-   Poset Isomorphism. Let P and P' be posets. A few ideas are:
    -   run Nauty isomorphism on Hasse diagrams P,P' to test possibility
    -   find chains of P,P', throw out if \# and sizes of chains not
        equal.
    -   using chains, create hash tables H,H' for p in P and p' in P'
        with {p=\>position of p in chains)} and {p'=\>position of p' in
        chains)}, throw out if size/content not equal.
    -   test isomorphism of graphs with conditions that p-\>p' only
        considered if H\#p===H'\#p'.
-   cellularResolution - up to sign function
-   Check [Function list for Stembridge's Posets
    Package](http://www.math.lsa.umich.edu/~jrs/software/posetshelp.html)
-   autGraph(P) \<--Call Nauty?
-   charPoly, f-poly, flag f-poly, flag h-poly, fVector
-   W-polynomial, Zeta polynomial
-   connected components
-   enumerate ~~partitionLattice~~, nonCrossingPartitionLattice,
    nonCrossingPairingLattice (Gwyn)
-   (28. July 2011) Zach Teitler asked for the ~~intersection lattice of
    a hyperplane arrangement.~~ clean-up, tests, document, subspace
    arrangement lattice (Gwyn)
-   (29. July 2011) Zach Teitler asked for the minimal building sets of
    an intersection lattice (indecomposible elements) and tests for
    isIndecomposible.
-   (28. July 2011) Dumitru Stamate asked for a GAP\<-\>M2 conversion
    for posets.

### Improve code

-   divisorPoset from x^a to x^b
-   lcmLattice
-   gradePoset
-   antichains
-   isEulerian

### To Clean, test, and document

-   Grading Posets
-   Poset of Lower Order Ideals
-   Dual Poset
-   Hasse Diagram Graph
-   Comparability Graph
-   Non-Comparability Graph
-   tikz Poset, drawPoset, scaling tikz etc.
-   adjoinMin, adjoinMax, augmentPost
-   isDistributive lattice code
-   antichains(P)
-   isAtomic
-   isConnected(P)
-   isEulerian(P)
-   flagPoset(Poset,List)
-   flagChains (Poset,List)
-   (28. July 2011) Dumitru Stamate asked for the divisor poset between
    x^alpha and x^beta.
-   J(P) = distributive lattice or order ideals
-   all antichains in P = essentially the same as J(P)
-   the Moebius function

### Suggestions

From Vic Reiner on 26. July 2011 for Posets package:

-   all linear extensions of P
-   the Greene-Kleitman partition \\lambda(P)
-   zeta polynomial Z(P,m)
-   compute the rank-generating-function if ranked
-   (attempt) to test for poset isomorphism between two posets.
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
