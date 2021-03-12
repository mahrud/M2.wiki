---
title: Toric Varieties and Related
permalink: wiki/Toric_Varieties_and_Related/
layout: wiki
---

Things to add or change in NormalToricVarieties.m2
--------------------------------------------------

-   <s>Add a strategy option to makeSimplicial that allows one to make
    it simplicial without adding rays</s>(René)
-   <s>Add a function to insert a cone into the fan of a
    NormalToricVariety. This cone should be given by a set of rays and
    must be contained in one of the cones of the fan</s>(René)
-   Add a function isOrbifold
-   Add functions <s>is Fano, isCartier, isQQCartier, isAmple,
    isVeryAmple</s> (René), isSemiprojective
-   <s>Import all functions from ToricResolve.m2 into
    NormalToricVarieties.m2</s> (Alexandra)
-   <s>Add new option to makeSmooth and resolve which picks a ray of
    maximum order with respect to the quotient group of the ambient
    lattice mod the lattice spanned by the rays of a cone</s>
    (Alexandra)
-   Documentation needed for
    -   <s>halfspaces,</s> (René)
    -   <s>hyperplanes,</s> (René)
    -   <s>stellarSubdivision</s>, (Alexandra)
    -   <s>fan,</s> (René)
    -   <s>isComplete</s>, (Alexandra)
    -   <s>isPure</s>, (Alexandra)
    -   <s>insertCone,</s> (René)
    -   <s>normalToricVariety(Polyhedron/Fan), </s> (René)
    -   <s>isFano, </s> (René)
    -   <s>isCartier,</s> (René)
    -   <s>isQQCartier,</s> (René)
    -   <s>isAmple, </s> (René)
    -   <s>isVeryAmple</s> (René)
    -   <s>polytope(divisor(List),NTV)</s> (René)
    -   <s>polytope NTV</s> (René)
    -   <s>makeSimplicial</s> (Alexandra)
    -   <s>isProjective</s> (René)
    -   <s>examples for dim(Cone,NTV)</s>(Alexandra)
-   Add a function that takes a polytope and returns the normal toric
    variety of the normal fan and the given divisor

Divisors on NormalToricVarieties
--------------------------------

-   <s>Create a new type ToricDivisor. This should be a hashTable with
    keys coefficients,variety,cache</s> *(René)*
-   <s>Make all existing functions that consider divisors given by just
    a list access ToricDivisor s</s> *(René)*
