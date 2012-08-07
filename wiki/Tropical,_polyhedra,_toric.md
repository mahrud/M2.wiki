---
title: Tropical, polyhedra, toric
permalink: wiki/Tropical,_polyhedra,_toric/
layout: wiki
---

To Do List

-   Polymake interface
    -   

-   Make Polyhedra utilize Polymake if available.
    -   Translate types: cones, fans, polyhedra, polyhedral complexes
    -   Important commands: convexHull, posHull, dualCone, fVector,
        vertices, rays, latticePoints, hilbertBasis, intersection,
        volume, normalFan, dim, etc
-   Polyhedra package
    -   Mixed Volume computations (can do this via Polymake)
-   gfanInterface2 (vs. gfanInterface)
    -   Merge Andrew's changes with version of Josephine and Anders
-   Use gfan interface to build polytope from its tropical hypersurface
-   Toric Vector Bundles -- translate between different presentations

Running the Polymake interface on Mac
-------------------------------------

The current Polymake interface assumes that you can run the command

polymake \[script\_file\]

in the terminal to run a polymake script. However, this does not work on
some Mac machines. If you have this problem, maybe you can try the
following:

1\. Duplicate the file
/Applications/polymake.app/Contents/MacOS/polymake.start into
/Applications/polymake.app/Contents/MacOS/polymake.start2.

2\. Open the new file polymake.start2 with a text editor. Add "$@"
(without quotation marks) to the end of the last line of the file. So
the last line is now "$ResourcesDir/polymake/bin/polymake $@" (without
quotation marks).

3\. Create a new file named polymake in the directory /usr/local/bin/,
type the following:

/Applications/polymake.app/Contents/MacOS/polymake.start2 $@

4\. Open a terminal and type the following:

chmod +x /usr/local/bin/polymake

I hope it helps.

Notes on Polyhedra2
-------------------

Polyhedra2.m2 has been checked into svn. This should evenutally replace
Polyhedra

-   Currently has types Cone and Polyhedron, both implemented as mutable
    hash tables
-   Keys in has tables have names derived from Polymake. E.g.
    INPUT\_RAYS -\> InputRays
    -   Values are exactly in the formula used by Polymake (not formerly
        used by Polyhedra)
    -   Values are calculated on demand and then stored
-   Caveats:
    -   The type Polyhedron has keys InputLineality and LinealitySpace,
        which are used in Polymake only for cones
    -   Certain key pairs must occur together

<!-- -->

-   Currently works:
    -   convexHull, vertices, rays, linSpace, hyperplanes, halfspaces,
        intersection, posHull
-   Partially functionality:
    -   <s>intersection, posHull</s>
-   To Do:
    -   types Fan and PolyhedralComplex
    -   Outsourcing to Polymake: start with computeRays and
        computeHalfspaces
    -   Add further old Polyhedra commands

Polymake Interface (Proposal)
-----------------------------
