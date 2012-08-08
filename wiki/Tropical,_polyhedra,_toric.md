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
        intersection, posHull, ambDim, ==
-   Partially functionality:
    -   <s>intersection, posHull</s>
-   To Do:
    -   types Fan and PolyhedralComplex
    -   Outsourcing to Polymake: start with computeRays and
        computeHalfspaces
    -   Add further old Polyhedra commands

Polymake Interface (Proposal)
-----------------------------

### Types

-   type PolymakeCache
    -   Describes a cache for a polytope, including a list of all known
        properties and a polymake object file.

*Comment by Nathan: I would suggest not creating a new type. Instead, we
could use the type PolyhedralObject from Polyhedra2.m2. It is no problem
to add extra keys, such as one giving the location of a polymake object
file.*

### Basic Methods

-   method runPolymake(String)
    -   Run a polymake script. This is the most basic thing for an
        interface, and is needed by everything else in the package.
    -   Input: a Polymake Script
    -   Output: whatever Polymake prints
    -   Example:
        -   runPolymake("print 1");

<!-- -->

-   method runPolymake(String,String)
    -   Run a polymake script and cache the object with the given name.
    -   Input: the first argument is a polymake script. the second
        argument is the name (without dollar sign) of the object in the
        script to cache.
    -   Output: a PolymakeCache object
    -   Example:
        -   runPolymake("use application polytope; my $a=cube(2,2);",
            "a");

### Interfacing methods

Important note: For all the following methods, part or all of the result
may also be stored in the hash table of the input.

Important note: After running with Polymake, two new keys will appear in
the input object: polymakeFile (of type String) is the name of the
Polymake temporary file, and availableProperties (of type List) is the
list of all properties in the Polymake temporary file.

-   method runPolymake(PolyhedralObject,String)
    -   Asks Polymake for a property of a polytope.
    -   Input: a PolyhedralObject object containing known properties of
        a polytope, and the name of the property to ask for.
    -   Output: the value of the property.
    -   Example:
        -   runPolymake(new PolytopeObject from new HashTable from
            {"POINTS"=\>\[\[1,2,3\],\[4,5,6\],\[7,8,9\]\]}, "FACETS");

<!-- -->

-   method runPolymake(PolyhedralObject,List)
    -   Asks Polymake for multiple properties of a polytope.
    -   Input: a PolyhedralObject object containing all known properties
        of a polytope, and a list containing the names of the properties
        to ask for.
    -   Output: a list containing values of the asked properties.

<!-- -->

-   method runPolymake(HashTable,String,parseAllProperties=\>true)
    -   same as above, but parses all properties into the input object.

<!-- -->

-   method runPolymake(HashTable,List,parseAllProperties=\>true)
    -   same as above

### Cache Methods

-   method hasProperty(PolymakeCache,String)
    -   checks if a cache contains a property
-   method getProperty(PolymakeCache,String)
    -   gets the value of a property
    -   Example:
        -   cache = runPolymake(new HashTable from
            {"POINTS"=\>\[\[1,2,3\],\[4,5,6\],\[7,8,9\]\]}, "FACETS",
            cache=\>true);
        -   facets = getProperty(cache,"FACETS");
-   method getPropertyNames(PolymakeCache)
    -   gets a list of all properties in the cache
-   method getAllProperties(PolymakeCache)
    -   gets a hash table containing all known properties

*Comment by Nathan: if PolymakeCache is a hash table (as would be the
case if we use PolyhedralObject instead) then we already have this
functionality.*

### Methods for Running Polymake with Cache

-   method runPolymake(PolymakeCache,String)
    -   Runs polymake with cache for a property. The result is stored in
        the same cache object.
-   method runPolymake(PolymakeCache,List)
    -   Runs polymake with cache for a list of properties. The result is
        stored in the same cache object.
