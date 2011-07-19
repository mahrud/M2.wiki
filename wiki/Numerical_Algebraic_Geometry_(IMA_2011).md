---
title: Numerical Algebraic Geometry (IMA 2011)
permalink: wiki/Numerical_Algebraic_Geometry_(IMA_2011)/
layout: wiki
---

Agenda
======

-   <i>Interfaces:</i> Some functions in NumericalAlgebraicGeometry
    already have ability to easily substitute one homotopy solver with
    another. The idea is to have all interfaces to Numerical AG software
    as separate packages that would integrate seemlessly and use the
    same data types.
    -   Dan(Bates) will look at the interface for Bertini.
    -   Jan, Sonja, Elizabeth are in charge of the interface for
        PHCpack: work on functions for numerical irreducible
        decomposition: e.g., make cascade return witness sets, export
        monodromyBreakup, etc.

<!-- -->

-   <i>Data types:</i> NAGtypes.m2 collects the common data types such
    as Point and WitnessSet.
    -   Discuss what the common types should be. (Everybody in the group
        should participate.)
    -   Go over the issue of interdependencies between the packages.
        Dan(Grayson) can help.

<!-- -->

-   <i>Schubert calculus:</i> Abraham is in charge of
    NumericalSchubertCalculus
    -   Check that the current functionality works with all available
        homotopy trackers.
    -   Jan has worked before on Littlewood-Richardson homotopies.
        Abraham, Jan, and Anton should discuss their implementation in
        M2.

<!-- -->

-   <i>Dual bases and Hilbert functions:</i> NumericalHilbert is
    developed by Robert.
    -   All functions should be able to take both exact (in QQ\[...\])
        and approximate (in CC\[...\]) input.
    -   Termination criterium in dual basis computation for a
        positive-dimensional ideal.

<!-- -->

-   <i>Tropical G meets Numerical AG:</i> Compute tropical curves using
    heuristics and numerics.
    -   Henry, Josephine, Anders (and Anton) use
        NumericalAlgebraicGeometry to slice amoebas and extract integer
        vectors from their tentacles.
    -   Henry thinks on how to go about arbitrary precision linear
        algebra in M2.

Comments
========

-   July 19: Anton posted agenda; feel free to edit.

[Return to the IMA2011 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_IMA2011)

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)
