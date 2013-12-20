---
title: Visualization
permalink: wiki/Visualization/
layout: wiki
---

[Berkeley2014 - Main
Page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Berkeley2014_-_Main_Page)

**Authors**

------------------------------------------------------------------------

-   Brett Barwick
-   Elliot Korte
-   Branden Stone
-   Will Smith
-   Julio Urenda
-   Jim Vallandingham -- Not at Berkeley

**Synopsis**

------------------------------------------------------------------------

We would like to use various JavaScript libraries to visualize algebraic
objects. For example, monomial ideals in two or three variables can be
visualized on an integer lattice. With the Visualize.m2 package, a user
can give M2 a monomial ideal and an interactive image of the lower
boundary of the exponent set will be displayed in the default browser.
We have also implemented this for graphs. Examples of both are given
below in the \*Existing Methods\* section.

**ToDo List**

------------------------------------------------------------------------

1.  Add items to this list.
2.  Make the following into a list.

We would like to continue developing this package with visualizations of
other objects such as (but not limited to): simplicial complexes,
integral closure, posets, convex polyhedra, cones, and fans.

Currently the communication of this package is one way. That is, M2
exports computations to an html file and then opens the file in a
browser. We would like to be able to have the browser send information
back to M2 as well. The ability to send information from the browser to
M2 is demonstrated in the tutorial section of
<http://web.macaulay2.com/>. On a mouse click, text is sent from a html
file to a M2 session for computation. As a particular example, we would
like the following actions:

1.  User inputs a graph G into M2;
2.  an interactive image is produced in the browser;
3.  the user adds vertices to edges to create a subdivision H of the
    graph G;
4.  this new graph H is then sent to M2 where the user can run further
    computations.

With all visualized objects, we would like to create as many useful
interactions as possible. For instance with the interactive graph we
would like the following abilities:

-   deleting edges and vertices;
-   contracting edges;
-   adding edges and vertices;
-   ability to zoom into a section of a graph;
-   search and find patterns given by user.

Overall, we would like to create a visual interface for M2 in the
browser.

**Existing Methods**

------------------------------------------------------------------------

There are currently two stable methods:

visIdeal(Ideal)

-   input: A monomial ideal of a polynomial ring in 3 variables.
-   output: An interactive image (in the browser) of the lower boundary
    of the exponent set of the ideal.
-   example: <http://math.bard.edu/bstone/visideal/>

visGraph(Graph)

-   input: A graph G.
-   output: An interactive image (in the browser) of the graph G.
-   example: <http://math.bard.edu/bstone/visgraph/>

------------------------------------------------------------------------

[Berkeley2014 - Main
Page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Berkeley2014_-_Main_Page)
