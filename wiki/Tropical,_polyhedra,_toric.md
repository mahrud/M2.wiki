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

polymake \[file\] \[property\]

to run polymake. However, this does not work on my laptop (Mac OS 10.7).
If you have the same problem, maybe you can try the following:

Copy the following into /Users/\[your Mac user name\]/.bashrc (create a
new file if it does not exist):

PATH=$PATH:/Applications/polymake.app/Contents/MacOS/

export PATH

export POLYMAKE\_USER\_DIR="${HOME}/.polymake-macbundle"

export POLYMAKE\_BASE\_PATH=$ResourcesDir/polymake

export
LD\_LIBRARY\_PATH=$ResourcesDir/lib:$ResourcesDir/include/boost\_1\_47\_0/:$LD\_LIBRARY\_PATH

export CPLUS\_INCLUDE\_PATH=$ResourcesDir/include/

export CFLAGS=-I$ResourcesDir/include/

export CPPFLAGS=-I$ResourcesDir/include/

export
PERL5LIB=$ResourcesDir/lib/perl5/site\_perl/$perlversion/darwin-thread-multi-2level/:$ResourcesDir/polymake/lib/polymake/lib/:$ResourcesDir/lib/perl5/:$ResourcesDir/polymake/lib/polymake/perlx/:$ResourcesDir/polymake/share/polymake/perllib/:$PERL5LIB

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
    -   convexHull, vertices, rays, linSpace, hyperplanes, halfspaces
-   Partially functionality:
    -   intersection, posHull
-   To Do:
    -   types Fan and PolyhedralComplex
    -   Outsourcing to Polymake: start with computeRays and
        computeHalfspaces
    -   Add further old Polyhedra commands
