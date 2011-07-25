---
title: Algebraic Statistics (IMA2011)
permalink: wiki/Algebraic_Statistics_(IMA2011)/
layout: wiki
---

In the time before the workshop this group should discuss their goals
and projects more precisely and narrow to a few key questions. There are
general interest overlaps and thus all are listed under this general
topic. (This strategy worked well in the Colorado workshop, so it would
be a good idea to start the same kind of discussion here and share
ideas.)

-   \[7Jul2011\] For example, one subset of this group is likely to work
    on the interface between Macaulay 2 and R. Vishesh wrote the
    interface between R and 4ti2 already, and some of us might want to
    get acquainted with this as well. --Sonja

<!-- -->

-   \[20Jul2011\] I think that there are some issues with the graphical
    models package to work on: for example, making sure that the all the
    functions involving directed/ mixed graphs are compatible (some
    functions only take mixed graphs as input, but they should be able
    to handle both mixed graphs and digraphs, or vice versa). Also, I
    would like to see the addition of undirected graphical models to the
    graphical models package. --Seth

<!-- -->

-   \[21Jul2011\] FYI: Vishesh will present his R4ti2 interface during
    the workshop.

<!-- -->

-   \[23Jul2011\] In regards to possible functionality that would be
    useful from R, it would be nice if a user could run the
    Metropolis-Hastings algorithm in M2 using a Markov basis. Maybe we
    can discuss which functions in R are available for this and what we
    can already do in M2. --Elizabeth

<!-- -->

-   ... please fill in your ideas/goals/questions/hopes/ draft
    algorithms that need to be put into M2...\*

### GraphicalModels.m2

-   add/edit functions for undirected graphs?
-   trekIdeal doesn't do what it is supposed to when you give it
    statements S (the ideal may not always be the same so edit the
    documentation and edit method accordingly) -- make 2 methods.
-   a bug in covarianceMatrix - only for the MixedGraph option: there is
    no such thing as R\#GaussRing\#0, instead it should just be
    R\#GaussRing. For a Digraph, the method works; for a MixedGraph, the
    method does not work. We found this by calling trekIdeal.
-   is there a method that gets the vanishing ideal of a MixedGraph??

What GraphicalModels.m2 should look like:

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)

### Redoing the Gaussian Graphical Models Package

-   Separate the computation of graphical models vanishing ideal from
    the computation of ideals defined by t-separation. Give these
    functions new names.

<!-- -->

-   Can't currently compute both the vanishing ideal of a directed graph
    and the t-separation ideal in the same Gaussian ring.

<!-- -->

-   Make all Gaussian graphical model computations work for all graph
    classes (mixed graph, bigraph, digraph, and graph)
