---
title: Algebraic Statistics
permalink: wiki/Algebraic_Statistics/
layout: wiki
---

Wish List
---------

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

Progress
--------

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
