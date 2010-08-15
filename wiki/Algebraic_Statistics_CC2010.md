---
title: Algebraic Statistics CC2010
permalink: wiki/Algebraic_Statistics_CC2010/
layout: wiki
---

In the time before the workshop this group should discuss their goals
and projects more precisely and narrow to a few key questions. There are
general interest overlaps and thus all are listed under this general
topic.

For example, one subset of this group is likely to work on the
GraphicalModels package. Different groups of researchers/coders have
been working on different aspects of the newly titled GrapicalModels
package. One main goal of this workshop is to complete the update on the
discrete models, integrate that work with the work done for normal
distributions, and further the completion of a single useful package.

-   Question: GraphicalModels is currently for discrete models, right?
    What is the phrase "work done for normal distributions" referring
    to? (Sonja, 21.7.2010.)
-   Answer: GraphicalModels works, as it is, in theory, for discrete
    models (I put these qualifiers here as it is not well tested yet and
    probably needs work -- by me, of course), but Luis and his student
    Alex have been doing lots of work for normal distributions (Gaussian
    models) and one big goal Luis and I have for this workshop is to get
    all of that into GraphicalModels and get the whole package working
    in a way that makes it ready for public consumption. (Amelia,
    21.7.2010)
-   Great. I'd be happy to help if needed. (Sonja, 29.7.2010)

<!-- -->

-   Question: Where can I find the lastest version of
    GraphicalModels.m2? I'm looking at its predecessor, Markov.m2.
    Personally, I would like to have a function that gives the
    parametrization of a graphical model, because currently Markov.m2
    only gives its Markov ideal. (Shaowei, 2.8.2010)

<!-- -->

-   Note: the Betti numbers give (partial) information about Markov
    basis for a hierarchical model. What Eduardo and the "monomial
    ideals" group will do needs to be linked to AlgStats. (Sonja,
    7.8.2010)

day 1
-----

-   Amelia's update on current state of affairs: there is already a
    "Graphs.m2" package. Think about whether functions need to be in
    Graphs.m2 or GraphicalModels.m2.
-   What is GraphicalModels.m2? it is really just Luis' Markov.m2
    updated to be compatible with Graphs.m2.
-   TO DO: go through GraphicalModels and figure out what works and what
    doesn't; if there are problems, most likely has to do with
    compatibility with Graphs.
-   Ultimately, have one GraphicalModels package, including a folder
    with different file for discrete, Gaussian ,etc.

<!-- -->

-   Graphs.m2: TO DO: make a Bigraph. Then, mixedgraph will have 3
    hashtables (graph, digraph and bigraph overlayed).

day 2
-----

-   Topological ordering and DFS implemented in Graphs.m2; this can be
    used if we want to relabel the nodes in a Graph or Digraph within
    GraphicalModels.m2. Currently lables can be anything, but we needed
    a way to relabel to integers consistently.
-   Luis removed the ordering issue from almost all code from
    GraphicalModels.m2
-   Documentation started/continued for Graphs.m2 \[Amelia\]

day 3
-----

-   Documentation issues started to be resolved for GraphicalModels.m2.
    Sonja in charge of this.
-   A lot of work is being done on the Gaussian graphical models part.
    Currently it sits in SEM.m2 (structural equation models), but it
    will be moved to GraphicalModels.m2 at the end.
-   GraphicalModels has code to work on Gaussian Bayesian networks, but
    SEM.m2 extends this to work for general Gaussian graphical models
    which are models based on graphs with directed and bidirected edges.
    Bidirected edges in this context play a different role than
    undirected edges. This is work of Shaowei, Alex and Luis.
-   GraphicalModels.m2 continues its transition to be compliant with the
    new Graphs package. Luis in charge of this.

day 4
-----

-   we were so busy working, i forgot to update all the documentation
    changes. \[sonja\]
-   Documentation for GraphicalModels.m2 continues. Also, we have
    started to change the main

functions so that the package can handle general input graphs with
vertices labeled arbitrarily. \[Luis\]

-   The main algebraic functions for Gaussian graphical models have been
    implemented. That is, the creation of

the ring and ideal corresponding to a SEM and also the main function to
check parameter identification \[Shaowei and Alex\]

-   The MixedGraph structure started being implemented in Graphs.m2 to
    serve as the input structure for SEM.m2 \[Luis\]

day 5
-----

-   Alex and Shaowei: We have been working on mixed graphs and
    structural equation modeling (SEM). The main work is converting
    Luis' Singular "Gaussian.lib" code to M2 code. The code is stored in
    SEM.m2, and will be merged with GraphicalModels.m2 when everything
    is ready.
    -   we added a type 'MixedGraph' and its constructor in Graphs.m2
    -   we added a type 'Bigraph' in SEM.m2, because it is specific to
        SEMs. It is really just a special type of Graph.
    -   we wrote a function "identify" which checks if an SEM is
        identifiable or d-identifiable.
    -   we wrote a function "trekSeparation" which computes the list of
        'maximal' trek separation conditional independence statements up
        to symmetry.
    -   we wrote a function "trekIdeal" which converts the trek
        separation statements into polynomial equations.
    -   we added helper functions in Graphs.m2.
        -   "pathConnected(A,G)" which computes the vertices which can
            be reached from a vertex set A by directed paths within the
            directed graph G.
        -   "adjacencyHashTable" which creates a hash table instead of a
            matrix for the adjacency matrix, since the vertices may not
            be labeled by numbers.
-   Shaowei: Some issues with Graphs.m2 -
    -   LabeledGraph does not seem to be working in Graphs.m2 because it
        is declared to be of type Graph, but it really is a hashTable
        with two keys "graphData" and "labels". Corrected this.
    -   SimpleGraph returns a Graph, but the edges do not repeat. I
        think it is better to return a Digraph. I took the liberty of
        correcting this, but I hope this does not conflict with any
        other packages.

<!-- -->

-   Sonja: tired of documenting all these things. more then 1/2 of the
    methods are documented. Luis has been reorganizing the code. I added
    functionality and optional arguments for markovRing, etc.
