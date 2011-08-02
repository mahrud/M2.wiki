---
title: Intersection Theory
permalink: wiki/Intersection_Theory/
layout: wiki
---

Discussion
==========

-   Christine: My plan is to implement an existing algorithm for the
    computation of Chern and Segre classes, so I've posted a project
    description below. What are your plans and ideas?
-   Kaisa: I am working on a chern polynomial functions. It looks like I
    have accurate algorithms for chern polynomials of ideals and
    modules, and something that works for many coherent sheaves. I also
    have a function that seems to work for calculating the Chern
    polynomial of a projective variety using the short exact sequence
    that involves tangent sheaves.

Chern and Segre classes of projective varieties
===============================================

Chern and Segre classes are important invariants of varieties and
schemes, mainly in intersection theory and enumerative geometry. The aim
of this project is to implement the algorithms from the following
articles:

-   Chern Numbers of Smooth Varieties via Homotopy Continuation and
    Intersection Theory
-   A method to compute Segre classes

(See relevant papers below.)

There exists a [test
implementation](http://www2.math.su.se/~jost/segreimplementation.htm).

### To Do List

-   Implement the symbolic version properly
    -   <s>turn the test implementation into a package</s>
    -   <s>write proper documentation for segreClass and CFClass (rename
        to chernClass?)</s>
        -   <s>find nice examples</s>
        -   <s>explain degree</s>
    -   <s>output as polynomial in the hyperplane class?</s>
    -   <s>Let user provide Chow ring</s>
    -   <s>check user input for correctness</s>
    -   <s>allow different kinds of user input (ideal, variety)</s>
    -   <s>internal commenting</s>
    -   <s>write tests</s>
    -   test and proofread everything
    -   <s>Find name for package: CharacteristicClasses, ChernSegre?
        Find names for functions: chernClass vs chern vs ?</s>
    -   <s>Rename package to characteristicClasses </s>
-   Implement a numerical version using the regenerative cascade from
    [Bertini](http://www.nd.edu/~sommese/bertini/)
    -   <s> --\> NAG group </s>
    -   write a version of internalSegre that uses bertini's
        regenerative cascade
        -   write bertini-input file and call bertini
        -   parse bertini-output file
        -   handle special cases
-   Ideas for future work
    -   Segre classes s(X,Y) for more general Y
    -   CSM classes
    -   computing pinch points, ...
    -   Euler characteristic
    -   Include Aluffi's algorithm or implementation
    -   Include examples

### Relevant papers

-   [Chern Numbers of Smooth Varieties via Homotopy Continuation and
    Intersection Theory](http://arxiv.org/abs/0909.2111) (Sandra Di
    Rocco, David Eklund, Chris Peterson, Andrew J. Sommese)
-   A method to compute Segre classes (David Eklund, Christine Jost,
    Chris Peterson), unfortunately not on the arxiv yet
    -   [slides for talk by
        David](http://www.math.kth.se/~dirocco/ML2011/CIAMWORKSHOP/25/segretalk.pdf)
    -   [poster by
        Christine](http://www2.math.su.se/~jost/posterGAeL.pdf)
-   [Regenerative cascade homotopies for solving polynomial
    systems](http://www.math.tamu.edu/~jhauenst/preprints/hswRegenCascade.pdf)
    (Jonathan D. Hauenstein, Andrew J. Sommese, and Charles W. Wampler)

Chern polynomials of projective varieties
=========================================

Chern polynomials are useful for compactly representing Chern classes of
varieties. The file I added to svn has functions for chern polynomials
of ideals/modules/coherent sheaves, chern polynomials for the tangent
sheaf of a projective variety, and a little function that
combinatorially takes a hilbert series to a chern polynomial. CAVEAT:
taking the chern polynomial of (tangentSheaf ProjectiveVariety) will
\*not\* give the correct output!! This is still a mystery to me.

### To Do List

-   test more rigorously!
    -   works for degree d hypersurfaces for sure
    -   test against Christine's examples and functions
-   merge with Christine's work?
-   document
    -   all the basics
    -   include examples

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)
