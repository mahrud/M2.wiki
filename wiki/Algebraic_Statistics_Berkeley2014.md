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
    Rodriguez, Caroline Uhler, and Piotr Zwiernik to discuss other goals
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
with edges 1\>2 and 2-\>3 and bidirected edge 1\<-\>2.

Tuesday, January 7
------------------

We have finally established a concrete goal of this project. We are
going to develop a package to compute maximum likelihood estimates for
graphical models. This package should be able to compute MLEs for
Gaussian and discrete graphical models on undirected, directed, and
mixed graphs. It should contain procedures to maximize the likelihood
function as a constrained problem of implicit models and also as an
unconstrained problems of models defined parametrically.

We decided to focus first on structural equation models. These are
Gaussian graphical models on mixed graphs with directed and bidirected
edges.

Today we started writing code to compute the MLE for these models both
implicitly and parametrically.

-   The implicit version is still not fully working or perhaps the last
    steps in the method are too computationally intense to finish even
    for small graphs. We tried graphs on 4 variables, but we will soon
    start testing graphs on 3 variables.

<!-- -->

-   For the parametric version, we wrote a function to compute the
    likelihood equations (or score equations). It is in the file
    testGraph.m2. It was implemented using the covariance matrix, but we
    will also implement a version using the concentration matrix
    instead. The next step is to try to solve these equations either in
    M2 or using Bertini or Magma.

Luis asked whether this functions should have as input the model and
data or just the latter. We need to decide this at some point. We plan
to clean up this procedure and then test it some more (perhaps against
R). Once this is done, the plan is to compute the MLE of undirected
graphical models.

At the end of the night, Dave packaged the score equations into the
skeleton of a new package, GraphicalModelsMLE in github. (Is this the
best name? Should we rename it?) Here are a few bugs to address:

-   When GraphicalModels creates gaussianRings, it seems to require an
    extra "use R" command that is not normally needed. Is this a bug? If
    not, hould we document it more prominently?
-   Although GraphicalModelsMLE has "needsPackage Graphs" and
    "needsPackage GraphicalModels" it appears that the user still has to
    load these packages before running examples. Is there a way to
    eliminate this step?
-   Bertini does not like variables with subscripts
