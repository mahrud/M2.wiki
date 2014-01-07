---
title: Algebraic Statistics Berkeley2014
permalink: wiki/Algebraic_Statistics_Berkeley2014/
layout: wiki
---

The main goal of this project is to extend the GraphicalModels package.
GraphicalModels is a package for algebraic statistics. It constructs
ideals of discrete and Gaussian graphical models. We plan to focus
mainly on Gaussian graphical models (Structural Equation Models). There
are several methods that need to be developed

-   Write a procedure to compute the maximum likelihood equations of a
    Gaussian graphical model.
-   Write methods to perform computations with mixed graphs whose
    directed part is cyclic.
-   Make all Gaussian graphical model computations work for all graph
    classes (mixed graph, bigraph, digraph, and graph).
-   If time allows, we could also start writing the necessary code to
    work with mixed graphs that also have undirected edges.

Monday, January 6
-----------------

On the first day of the project we did the following activities:

-   Luis gave a mini-tutorial on Structural Equation Models (SEMs) and
    discussed the current capabilities of the GraphicalModels package.
-   We decided to focus our efforts in writing a procedure to compute
    the maximum likelihood equations for SEMs.
-   We would also like to link the GraphicalModels package with the sem
    R package.
-   We will have an evening meeting with Bernd Sturmfels, Jose
    Rodriguez, Caroline Uhler, and Poitr Zwiernik to discuss other goals
    for the rest of the week.

### Outcomes

We started to work on the example in page 5 of
<http://j-sag.org/Volume5/jsag-1-2013.pdf>

This is a graphical model on four random variables with directed edges
1-\>2, 1-\>3, 2-\>3, and 3-\>4 and bidirected edges 1\<-\>2 and 2\<-\>4

We were able to compute the likelihood equations in terms of the model
parameters (unconstrained problem).

We also started to work on it as a constrained problem using the
concentration matrix, but the computation of the 2x2 minors of the
Lagrange multipliers matrix did not finish.

So we tried a smaller example, a graphical model on 3 random variables
with edges 1\>2 and 2-\>3 and bidirected edge 1\<-\>2. This model has ML
degree 5 and we are in the process of using Bertini to solve our
equations numerically.
