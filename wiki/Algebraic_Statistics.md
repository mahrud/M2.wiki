---
title: Algebraic Statistics
permalink: wiki/Algebraic_Statistics/
layout: wiki
---

Wish List
---------

This wish list is from the beginning of this Workshop.

Write efficient algorithm for computing minimal generators of a toric
ideal without cmputing a GB first. In particular, there is an algorithm
for computing such for normal toric varieties --- but what is a good
implementation? e.g. we want to even see criteria for determining if the
directed graph of degrees/column vectors lead to a
disconnected/connected Gb graph without computing Gb.

Key we get unique up to \# of generators of a particular degree and we
only have to check up to degree d+1 where d = rank(A).

Finish PDS package

Finish Markov.m2 (vs. Markov.lib) there are routines that give different
answers. Issues?

TO DO list
----------

-   (Oct 30 2009) more functionality? (i.e. does there need to be a
    function that builds a tree for a given b, but without going through
    the whole graph? something like "buildFiberTree" in addition to
    "getFiberTree"?) \[SIGNED: Brandy and Sonja\]
-   (Oct 30 2009) visualizing the fiber tree? (cf. Markov.m2's
    "displayGraph") \[Brandy and Sonja\]
-   (Oct 30 2009) tests (sonja will start) \[Brandy and Sonja\]
-   (Oct 30 2009) examples (sonja will start) \[Brandy and Sonja\]
-   (Oct 30 2009) documentation main page intro w/ reference to theorem
    (sonja will start) \[Brandy and Sonja\]
-   (Oct 30 2009) when all of the above are done, start the short
    article for JSAG. Serkan's input needed as well... \[Brandy and
    Sonja\]
-   (Oct 30 2009 2:15pm) These fiber graphs can be HUGE for large
    matrices... One idea about what to do when we don't want to generate
    the whole graph G would be to generate a subset of it involving only
    \*specific\* columns. This might be of interest if we are interested
    in generators (relations) with restricted support. Another idea
    about what to do in this situation is build the graph G, and as we
    go along, store ONLY the b's that give rise to generators? So
    instead of calling it a "fiberGraph" it can be called a
    "degreeGraph" or something (brainstorming only). \[Sonja\]

Progress
--------

### THURSDAY:

Major progress today! There's finally a package "ToricFibers" with basic
functionality and basic outline of documentation. (The old file was
renamed.)  
To do: Missing tests. Missing theory in documentation.  
Currently: cleaning the code up and building in more functionality.

-   Markov.m2 is now named "GraphicalModels"
-   Discussions of graph and digraph lead to implementations that seem
    consistent and useful in ways potentially broader than algebraic
    statistics.
-   visualization of graph code nearly done. Ready to move onto markov
    relations.

To do: Continue implementations for undirected graphs -- particularly
markov relations and get implementation of parameterizations for all
graph types. Eventually do chain graphs as well and finally update
documentation.  
Currently: Finishing up visualization code and start markov relations
for undirected graphs.

### WEDNESDAY:

Checked in a first version of markovDegreesFromFibers.m2 !!  
Given a matrix A (normal toric ideal I\_A), the main functions do the
following:  
1) check if there is a generator of degree b for a given b  
2) get a minimal generator for a given b  
3) build a fiber tree (see Hochster's Thm) that stores this info for
\*all possible\* vectors b, which enables:  
4) listing all min gens of I\_A.

Added lots of documentation to Markov.m2, checked in.  
Currently: implementing the type undirected graph in Markov.m2.

### TUESDAY:

Nearly finished rough brute force implementation of algorithm for
computing directed acyclic graph that serves as key part of the
algorithm for computing minimal generators of a toric ideal ---
particular the portion needed to study (a) if there is an efficient
implementation and (b) if there is special structure in the case of
graphs arriving from statistical models that allows even more efficient
construction of the desired information.

Determined several useful matrices and corresponding directed acyclic
"graphs" for particular degrees by hand that serve both to understand
particular problems better and as examples on which to test the code.

Determined that the function "basis" in M2 is that needed for the PDS
package, but (1) the documentation for basis could use improvement and
(2) there may be a bug.
