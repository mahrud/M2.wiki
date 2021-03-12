---
title: Visualization
permalink: wiki/Visualization/
layout: wiki
---

[Berkeley2014 - Main
Page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Berkeley2014_-_Main_Page)

Synopsis
--------

We would like to use various JavaScript libraries to visualize algebraic
objects. For example, monomial ideals in two or three variables can be
visualized on an integer lattice. With the Visualize.m2 package, a user
can give M2 a monomial ideal and an interactive image of the lower
boundary of the exponent set will be displayed in the default browser.
We have also implemented this for graphs.

Examples:

-   Ideal: <http://math.bard.edu/bstone/visideal/>
-   Graph: <http://math.bard.edu/bstone/visgraph/>

Goals
-----

1.  Modify visIdeal (Branden)
    1.  get 2D ideal working (done)
    2.  have detect 2D vs 3D pass error if not (done)
    3.  edit scaling of output (done)
    4.  pass variable labels in both 2D and 3D
    5.  Change prospective for seeing dual
    6.  Export Tikz code
2.  create moveLibrary method (done)
3.  create 'edit 2 var ideal' method
4.  modify visGraph
5.  Convert graphs from 2D to 3D (Elliot)
6.  create build graph method (Brett and Julio)
    1.  add feature for loops and double edges
7.  create digraph method
8.  write documentation (Brett)
9.  Export from browser to M2
    1.  maybe just have a text to copy and paste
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

Accomplishments
---------------

### Mon, Jan 6

-   modified Visualize.m2 to work with Linux and Mac OS. Windows is
    unknown;
-   visIdeal was modified to incorporate rings with 2 vars;
-   headway was made on converting back and forth between 2D and 3D
    graphs;

### Tues, Jan 7

-   Created a JS template for an editable graph;
-   when building graphs, a feature was added to cut an paste M2 code
    for the graph;
-   Cleaned up and organized the file structure;
-   added scaling for both 2D and 3D for visIdeal;

### Wed, Jan 8

-   copyJS was created. This allows the user to copy the js libraries to
    any directory the choose;
-   some set backs on visGraph occurred, but progress was made;
-   fixed more path issues in the code;

### Thurs, Jan 9

-   More work on visGraphs template;
-   Created AuxiliaryFiles;
-   Created Configuration;

### Fri, Jan 10

-   Progress was made with the 3D graph template. Unfortunately this
    broke some functionality in the 2D graph template
-   Digraphs template was created;
-   Much of the functionality was restored from the 3D template
    integration.
-   discussions were had on what to do when we leave the Workshop.

Authors
-------

-   Brett Barwick
-   Elliot Korte
-   Branden Stone
-   Will Smith -- Not at Workshop
-   Julio Urenda
-   Jim Vallandingham -- Not at Workshop

------------------------------------------------------------------------

[Berkeley2014 - Main
Page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Berkeley2014_-_Main_Page)
