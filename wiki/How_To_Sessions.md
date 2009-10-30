---
title: How To Sessions
permalink: wiki/How_To_Sessions/
layout: wiki
---

Thursday, October 29, 2009
--------------------------

Questions for today:

-   Discuss promote vs lift vs substitute

Wednesday, October 28, 2009
---------------------------

### How to intersect lists and other objects

In fact to intersect just about anything (this assumes that intersection
makes sense, which it may not, for example with two ideals with
generating sets that are not necessarily comparable) called L and M use
the following  
  
set L \* set M  

### Documenting different output types and different input types

### loadPackage, installPackage, needsPackage, and load

Philosophically, one should basically always use needsPackage.

-   When developing new packages, using restart with needsPackage is
    best. Using loadPackage without restarting will overwrite variables
    set by a previous loadPackage while needsPackage won't, so if
    changes are made one needs to either restart (often, if not always a
    good idea when needing to reload variables) or use loadPackage to
    see changes.

<!-- -->

-   When writing a package that requires functions and variables from
    another package, one should use needsPackage (NOT loadPackage, so
    that the package is only loaded if needed) after the newPackage
    command. This usage will only allow the variables/functions in the
    other package to be used locally. If there are new types, for
    example, in the other package that that need to be used, e.g. f

Tuesday, October 27, 2009
-------------------------

New code should be formulated into a package format. Below is some
information that may be helpful in building careful packages.

### Examples

-   Several very good examples of well constructed packages are
    available at [Journal of Software for Algebra and
    Geometry](http://j-sag.org/Volume1/). All of these packages are
    refereed and checked by editors. For this reason they receive a
    certification shown in the documentation when users install the
    package.

<!-- -->

-   ReesAlgebra is a package distributed with Macaulay2 and is a good
    example of using the new documentation format (more below).

### Documentation

The easiest way to write documentation is to use the new "SimpleDoc"
format. Typing

-   print docTemplate

in Macaulay2 shows exactly the key pieces of a documentation node. All
of the documentation in ReesAlgebra gives good examples of how to
actually use each node.

-   print docExample

also gives very useful information for writing documentation in the new
simpler format. To get similar information for package format and
templates type

-   print docExample

again ReesAlgebra is one example of a package and [Journal of Software
for Algebra and Geometry](http://j-sag.org) has 3 good examples.

### Clearing Memory

-   clearAll is a function that clears all variables and output lines

<!-- -->

-   to reset or clear just one variable use symbol. For example, if x
    has been used in any number of ways, typing either QQ\[symbol x\]
    allows creation of a ring with x as a cleared variable or x = symbol
    x and QQ\[x\] does the same thing.

<!-- -->

-   apropos "clear" returns all functions that use the word clear. This
    is case sensitive, so to get all functions that use the world clear
    or Clear type apropos "\[cC\]lear".
