---
title: Numerical Algebraic Geometry CC2010
permalink: wiki/Numerical_Algebraic_Geometry_CC2010/
layout: wiki
---

This title is broad and while this group has clear overlapping
interests, they need to discuss the goals of this particular research
group for this particular workshop.

Comments
========

-   <i>Info for this group:</i> there are 3 people at UIC (Jan, Sonja,
    Elizabeth (student)) who are working on finishing up the interface
    for PHCpack and some of its newest functionality (not released yet).
    While PHCpack interface is just a \*subset\* of the NAG package, we
    felt the need to complete it on its own. We plan to be done by the
    end of August. Ultimately, there should be some kind of a merger.
    (Sonja Petrovic, 19.Jul.'10.)

<!-- -->

-   <i>On interfaces:</i> developing/finishing interfaces would be one
    of the main activities in the group: Dan(Bates) would look at the
    one for Bertini and it looks like PHC interface grew quite a bit
    (from the primitive one I have written). The "merger" or rather the
    ability to easily substitute one homotopy solver with another has
    already happened for some functions in NumericalAlgebraicGeometry.
    Abraham is working on numericalSchubertCalculus, which also should
    have an ability to work with any homotopy software. <i>(Anton, Aug
    2)</i>

TO DO
=====

-   Compute Galois Groups of Simple Schubert Problems
    -   Create a function to compute loops between solutions using
        homotopy continuation
    -   Compute the Group (interface with GAP) of the permutations given
        by the output of the previous function
-   Expand Pieri Homotopy to work for Special Schubert Problems and not
    just for Simple Schubert Problems.
-   Numerical irreducible decomposition:
    -   Equidimensional decomposition: create a union of (not
        necessarily irreducible) witness sets for a variety;
    -   Monodromy breakup: implement at top level;
    -   Linear trace test: check irreducibility of components.
-   Deflation
    -   Implement at top level;
    -   Track singular homotopy paths.
-   PHCpack interface:
    -   Combine bits written by various people into a separate package;
    -   Integrate selected functions of the above package into
        NumericalAlgebraicGeometry.

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
