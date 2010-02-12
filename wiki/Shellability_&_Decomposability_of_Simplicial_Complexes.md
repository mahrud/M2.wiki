---
title: Shellability & Decomposability of Simplicial Complexes
permalink: wiki/Shellability_&_Decomposability_of_Simplicial_Complexes/
layout: wiki
---

The working file is
\[trunk/M2/Macaulay2/packages/development/msri2010/SimplicialDecomposability.m2\]
on the SVN repository.

Milestones
----------

-   04\. February 2010: Version 1.0 -- available on the SVN repository and on
    [my
    site](http://www.ms.uky.edu/~dcook/files/SimplicialDecomposability.m2).

Goals
-----

-   Compute a shelling order of a shellable simplicial complex.
-   Compute whether or not a simplicial complex is shellable.
-   Compute whether or not a simplicial complex is vertex-decomposable.
-   Compute whether or not a pure simplicial complex is k-decomposable.

To Do
-----

-   <s>isShelling: actually determine if it is a shelling.</s>
-   <s>shellingOrder: actually find a shelling order</s>
-   <s>Add tests for isShelling, isSimplex, hVector, isShellable</s>.
-   <s>Add the more general k-decomposability routine.</s>
-   <s>Add tests for the k-decomposability routines.</s>
-   <s>shellingOrder: Add other Strategies beyond "Naive".</s>
-   <s>Implement not-necessarily-pure versions of:</s>
    -   <s>iskDecomposable</s>
    -   <s>isSheddingFace</s>
    -   <s>isShellable</s>
    -   <s>isShelling</s>
    -   <s>isVertexDecomposable</s>
    -   <s>shellingOrder</s>
-   <s>Thorough testing</s>
-   <s>Cache shelling order</s>
-   <s>Add fTriangle and hTriangle routines</s>
-   Optimise the code -- Always needed!
