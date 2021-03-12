---
title: Curves: Construction, parametrization, moduli spaces
permalink: wiki/Curves:_Construction,_parametrization,_moduli_spaces/
layout: wiki
---

Package RandomCurves
--------------------

-   Guidlines and naming conventions for packages RandomObjects that
    implement unirational constructions of objects in a moduli space --
    done
-   guidelines for nested constructions -- done

### planeCurves

-   interface to randomObjects -- done
-   streamline code -- done
-   internal documentation -- done
-   exertenal documentation -- done
-   tests -- almost done revision FG

### spaceCurves

-   interface to randomObjects -- done
    -   possibly add random HR-Module to this format --HC -- done
-   streamline code -- almost done
    -   streamline knownUnirationalComponents -- HC
    -   streamline expected Betti Table -- HC -- done
-   internal documentation -- done
-   exertenal documentation -- almost done
    -   document Ring ^ BettiTally -- I do not know how to document
        binary operators -- HC
-   tests -- HC -- done
-   implement some special cases (e.g. trivial exceptions Diameter 2 and
    cases of Diameter 4) -- FG and HC

### genus14Curves

-   interface to randomObjects -- done
-   streamline code -- HC - done
-   internal documentation -- HC - done
-   exertenal documentation -- FG
-   tests-- FG -- done (HC)

### canonicalCurves

-   interface to randomObjects -- done
-   streamline code -- HC -- done
-   internal documentation -- HC -- done
-   exertenal documentation -- FG
-   tests -- done

### randomCurves

-   package that bundles various RandomCurve packages -- FG
-   (random Curve)(g,r,d)

### randomObjects

-   internal documentation -- done
-   exertenal documentation -- done
-   tests -- done
-   randomObjectTemplate: add "nodocumentation" for create and certify

searchObjects
-------------

-   Guidlines and naming conventions for packages SearchObjects that
    implement search for of objects in moduli spaces -- partial FG
-   make search parallel -- partial
-   searchCurves
-   searchPointsOnVariety

paper on Random Curves
----------------------

-   first version -- FG

Package NefM0n
--------------

-   Write functions to implement proof of Fulton's conjecture from
    [Fulton's Conjecture for \\M\_{0,7}](http://arxiv.org/pdf/0912.3104)
    for general n.
-   Document package
-   Interface with linear programming solvers in Polymake and Maple
-   Check that basis orderings are consistent

Random Objects Wishlist
-----------------------

### tutorials

-   unirationality proof for g=12
-   automatic proof for unirationality via space curves
-   implementing a new randomObject (e.g. Mukai's K3-Surfaces)
-   add new constructions of space curves
-   Marta/Robin article

[Return to the Göttingen2011 Projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_G%C3%B6ttingen2011)
[Return to the Main Göttingen2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=G%C3%B6ttingen2011_-_Main_Page)
