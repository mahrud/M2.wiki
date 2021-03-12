---
title: Graph Theory and Posets
permalink: wiki/Graph_Theory_and_Posets/
layout: wiki
---

Much work has been done on this topic at previous workshops. So the
first task of this group is to assess the current status of this
project. Contacting Sonja Mapes (See MSRI2010 participant listings)
would be a good first step. Then determine a plan of action.

Sonja's suggestions
-------------------

-   Fix displayGraph for Hasse diagrams. (couldn't duplicate, but
    possibly was fixed by the below item)
-   <s>Fix displayGraph for graphs with vertices with names longer than
    one character.</s>
-   Fix tests at the end of the Posets code.

Day 1
-----

-   Fixed displayGraph bug.
-   Incidence/adjacency matrices.

Day 2
-----

-   Joined forces with [Algebraic Statistics
    CC2010](/wiki/Algebraic_Statistics_CC2010 "wikilink"). <s>Topological sort
    of digraphs.</s>

Day 3
-----

-   <s>Rewrite moebiusFunction code for Posets.</s>
-   Fix Poset tests. <s>3</s> 5 8 <s>11</s> <s>12</s> 13 14

Day 4
-----

-   Presented!
-   Continued incidence/adjacency matrices
-   Added isCyclic function, used to check that a digraph is indeed a
    dag before attempting topSort.
-   Fixed the rest of the original Posets tests, although now there is a
    conflict between adjacencyMatrix in Graphs and adjacencyMatrix in
    Posets.

Day 5
-----

-   Added showTikZ function, which uses dot2tex to display TikZ (or pgf)
    code for a graph.
-   Fixed adjacencyMatrix conflicts by moving everything to Graphs
    (including Floyd-Marshall algorithm)

Questions
---------

-   What about hypergraphs, multigraphs, loop graphs, weighted graphs,
    etc?
-   What about EdgeIdeals package?
-   Should neighbors/children of each vertex be lists or sets in the
    hash table? (I think lists so scan/apply can be used, but some
    methods, e.g., graph(List) and completeGraph(ZZ), spit out sets.)

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
