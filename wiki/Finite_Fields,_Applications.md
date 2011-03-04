---
title: Finite Fields, Applications
permalink: wiki/Finite_Fields,_Applications/
layout: wiki
---

Reverse Engineering Nested Canalzying Functions
-----------------------------------------------

Inferring dynamic biochemical networks is one of the main challenges in
systems biology. Given experimental data, the objective is to identify
the rules of interaction among the different entities of the network.
However, the number of possible models fitting the available data is
huge and identifying a biologically relevant model is of great interest.
Nested canalyzing functions, where variables in a given order dominate
the function, have recently been proposed as a framework for modeling
gene regulatory networks. Previously we described this class of
functions as an algebraic toric variety.

We implement the algorithm described in [Inferring Biologically Relevant
Models: Nested Canalyzing Functions](http://arxiv.org/abs/1011.6064) as
a package.

### Relevant papers

-   [Definition of
    NCF](http://www.ncbi.nlm.nih.gov/pmc/articles/PMC2330334/)
-   [Inferring Biologically Relevant Models: Nested Canalyzing
    Functions](http://arxiv.org/abs/1011.6064)

### To Do List

-   ~~Polynomial Dynamical Systems, explained~~
-   ~~Interpolation of time course data, we implemented this function,
    g~~
-   ~~ideal I of all functions vanishing on time course data T~~
-   ~~generate ideal with relation of coefficients for nested canalyzing
    functions~~
-   ~~define a type for time course data~~ The type is a
    MutableHashTable
-   ~~Algorithm~~
-   ~~Input/Output format, accept matrix, hashtables, and .dot wiring
    diagrams~~
-   ~~Groebner Basis, eliminate all b's~~
-   tests (run with *check "NCF"*)
-   documenation (install NCF, viewHelp ...)
-   ~~decide what functions to export~~ Only the ncfMain function?
-   ~~fix the coefficients, they should be only c's, no x's. Might need
    to make R\[x\] the outermost ring~~
-   ~~convert solutions (points in C) to polynomials~~
-   ~~nested canalyzing in any variable order, maybe such that the user
    can specify which order(s) to use?~~ We need a test for a different
    variable order
-   ~~one main function~~, tests, tests, tests...
-   Permutations on the variable orders
