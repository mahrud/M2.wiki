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

### Proposed test structure

I (David) think the test structure should be systematic. That is, I
think a more rigorous style should be in place. I propose the following
two styles. Opinions?

-   Proposed test styles:
    -   Each test would generate one or more posets and then run most if
        not all methods on the given poset(s).
    -   Each test only tests one method but on a variety of posets.

### David's to do list

-   For all enumerated/derived posets, add precomputed easy properties.
    (E.g., chain's are graded and ranked with an easy ranking
    functions.)
-   (28. July 2011) Dumitru Stamate asked for a GAP\<-\>M2 conversion
    for posets.
-   Thoroughly test the routine <b>isomorphism</b>.
-   Write tests and documentation

### Sonja's to do list

-   Write tests and documentation
-   \[Sonja: Do you have any methods you would like to implement (or see
    implemented--I'm happy to help)?\]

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
    -   ~~the Greene-Kleitman partition \\lambda(P)~~
    -   Hibi ring and P-partition ring
    -   given a graph, identify if it is a comparability graph (see
        [GoogleBooks](http://books.google.com/books?id=RrtXSKMAmWgC&lpg=PA157&ots=yHhWBa9AIY&dq=transitive%20orientation%20of%20a%20graph&pg=PA152#v=onepage&q&f=false))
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
