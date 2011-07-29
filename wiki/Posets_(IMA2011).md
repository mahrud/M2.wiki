---
title: Posets (IMA2011)
permalink: wiki/Posets_(IMA2011)/
layout: wiki
---

### To do list

-   Integral Homology of simplicial complexes (via GAP interface?)
-   Poset Isomorphism
-   ~~Grading Posets~~: clean-up, tests, document
-   ~~Poset of Lower Order Ideals~~
-   cellularResolution - up to sign function
-   ~~Dual Poset~~: clean-up, tests, document
-   ~~Hasse Diagram Graph~~: clean-up, tests, document
-   ~~Comparability Graph~~: clean-up, tests, document
-   ~~Non-Comparability Graph~~: clean-up, tests, document
-   Check [Function list for Stembridge's Posets
    Package](http://www.math.lsa.umich.edu/~jrs/software/posetshelp.html)
-   Cache values of ~~isLattice, isGraded, posetGrading,
    isDistributiveLattice~~, various invariants
-   ~~tikz Poset, drawPoset, scaling tikz etc.~~: clean-up, tests,
    document (Gwyn)
-   ~~adjoinMin, adjoinMax, augmentPost~~
-   ~~isDistributive lattice code~~
-   ~~antichains(P)~~
-   ~~isAtomicLattice~~
-   autGraph(P) \<--Call Nauty?
-   charPoly(P)
-   ~~isConnected(P)~~
-   ~~isEulerian(P)~~: clean-up, tests, document
-   isomPoset(P,Q)
-   ~~flagPoset(Poset,List)~~-subPoset given by grade list
-   ~~flagChains (Poset,List)~~-maximal chains in flagPoset
-   ~~fvector(Poset)~~
-   ~~fpoly~~
-   ~~flag f-poly~~
-   flag h-poly
-   W-polynomial
-   Zeta polynomial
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
-   (28. July 2011) Dumitru Stamate asked for the ~~divisor poset
    between x^alpha and x^beta.~~ clean-up, tests, document, add method
    for lists of exponents. (Gwyn)

### Suggestions

From Vic Reiner on 26. July 2011 for Posets package:

-   ~~J(P) = distributive lattice or order ideals~~: clean-up, tests,
    document
-   ~~all linear extensions of P~~ - Slow
-   ~~all antichains in P = essentially the same as J(P)~~: clean-up,
    tests, document
-   the Greene-Kleitman partition \\lambda(P)
-   ~~the Moebius function~~: clean-up, tests, document
-   zeta polynomial Z(P,m)
-   ~~test whether P is ranked~~, and compute the
    rank-generating-function if so
-   ~~test whether P is a lattice~~
-   (attempt) to test for poset isomorphism between two posets.
-   implement simplicial maps
-   loading workspace for GAP? batch call GAP?
-   cup products, cohomology operations (Posets or simplicial complexes)
-   better algorithms for clique complexes of graphs
-   Hibi ring and P-partition ring
-   given a graph, identify if it is a comparability graph
-   examine [Curtis-Green
    package](http://www.haverford.edu/math/cgreene/posets.html) for
    additional Poset libraries

### Poset Isomorphism

For poset isomorphism test for posets P, P', few ideas:

-   run Nauty isomorphism on Hasse diagrams P,P' to test possibility
-   find chains of P,P', throw out if \# and sizes of chains not equal.
-   using chains, create hash tables H,H' for p in P and p' in P' with
    {p=\>position of p in chains)} and {p'=\>position of p' in chains)},
    throw out if size/content not equal.
-   test isomorphism of graphs with conditions that p-\>p' only
    considered if H\#p===H'\#p'.

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)
