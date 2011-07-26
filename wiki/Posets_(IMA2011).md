---
title: Posets (IMA2011)
permalink: wiki/Posets_(IMA2011)/
layout: wiki
---

In the time before the workshop, the group should discuss a few key
ideas/goals/questions.

-   \[7Jul2011\] See the posets groups from previous M2 workshops on
    some ideas of what has been done.
-   \[7Jul2011\] status of the posets package = ? \[Gwyn, can you
    summarize this? --Sonja\]
-   \[7Jul2011\] to-do list =?

<!-- -->

-   To do list=
    -   Poset Isomorphism
    -   ~~Grading Posets~~: clean-up, tests, document
    -   Poset of Lower Order Ideals (Stephen)
    -   Flag f-vectors
    -   ~~Dual Poset~~: clean-up, tests, document
    -   ~~Hasse Diagram Graph~~: clean-up, tests, document
    -   ~~Comparability Graph~~: clean-up, tests, document
    -   ~~Non-Comparability Graph~~: clean-up, tests, document

[Function list for Stembridge's Posets
Package](http://www.math.lsa.umich.edu/~jrs/software/posetshelp.html)

-   -   Cache values of ~~isLattice~~, ~~isGraded~~, posetGrading,
        isDistributiveLattice, various invariants
    -   tikz Poset, drawPoset, etc. (Gwyn)
    -   distributive lattice code

Suggestions from Vic Reiner for Posets package:

-   \[26Jul2011\] J(P) = distributive lattice or order ideals
-   \[26Jul2011\] all linear extensions of P
-   \[26Jul2011\] all antichains in P = essentially the same as J(P)
-   \[26Jul2011\] the Greene-Kleitman partition \\lambda(P)
-   \[26Jul2011\] the Moebius function \[IMPLEMENTED, needs tests\]
-   \[26Jul2011\] zeta polynomial Z(P,m)
-   \[26Jul2011\] test whether P is ranked, and compute the
    rank-generating-function if so
-   \[26Jul2011\] ~~test whether P is a lattice~~
-   \[26Jul2011\] (attempt) to test for poset isomorphism between two
    posets.
-   \[26Jul2011\] implement simplicial maps
-   \[26Jul2011\] loading workspace for GAP? batch call GAP?
-   \[26Jul2011\] cup products, cohomology operations (Posets or
    simplicial complexes)
-   \[26Jul2011\] better algorithms for clique complexes of graphs
-   \[26Jul2011\] Hibi ring and P-partition ring
-   \[26Jul2011\] given a graph, identify if it is a comparability graph
-   \[26Jul2011\] examine [Curtis-Green
    package](http://www.haverford.edu/math/cgreene/posets.html) for
    additional Poset libraries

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
