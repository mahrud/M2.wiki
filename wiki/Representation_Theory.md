---
title: Representation Theory
permalink: wiki/Representation_Theory/
layout: wiki
---

Project 1: Intersection Theory (Schubert2)
------------------------------------------

Schubert2 is a package for computations in the (rational) Chow rings of
smooth varieties.

Major goals for this week:

-   Blow-ups: implement the ability to blow up a variety along a smooth
    subvariety whose intersection ring we understand
-   Maps to Grassmannians: last Fall, we implemented maps to projective
    spaces (given by supplying a line bundle on the source). We want to
    extend this to maps to Grassmannians. Eventually we should be able
    to do maps to arbitrary flag bundles.
-   Use Mike's new engine code for logg and expp, which are currently
    major bottlenecks for constructions of many examples.
