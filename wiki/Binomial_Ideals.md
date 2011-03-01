---
title: Binomial Ideals
permalink: wiki/Binomial_Ideals/
layout: wiki
---

### Work

-   Code Cleanup
    -   Update documentation -- Currently everything is documented.
    -   ~~make PartialCharacter a new class~~ I'm changing all
        occurrences of this
        -   Data
            -   ~~J - variable names of the lattice~~
            -   ~~L - lattice~~
            -   ~~c - vector of coefficients~~
            -   saturated - true/false
        -   write the constructor based on the "partialCharacter"
            function
        -   change the saturation function to return a list of saturated
            characters
        -   write documentation
    -   ~~Internal documentation~~ (Is in good shape)

<!-- -->

-   Implement Tests
    -   ~~Migrate existing tests from benchmark.m2~~
    -   Tests with Random ideals?
        -   How to generate a random binomial (actually pure-difference)
            ideal ?

<!-- -->

-   Performance Ideas
    -   Axis saturation should be implemented in C?
    -   Mapping precomputed Gröbner bases around
    -   Gröbner Walks?
    -   Handling of many std-monomials

<!-- -->

-   Long Term
    -   Type BinomialIdeal in the M2 core
    -   Finite Fields support
    -   Parallelism
