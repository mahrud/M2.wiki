---
title: Macaulay Inverse Systems
permalink: wiki/Macaulay_Inverse_Systems/
layout: wiki
---

The goal of the project is to implement Macaulay inverse systems
extending the existing commands fromDual and toDual to more general
setting, like non-graded (local) algebras, modules over polynomial rings
and other rings, as quotients of polynomial rings.

We have created new versions of from**Bold text**Dual and **toDual**
that work also for inverse systems of submodules of a free module. These
commands are called newFromDual and newToDual. As for the old versions,
they don't work over quotient rings.

However, we have also another version of fromDual, called
**modFromDual**, that works also for modules over a quotient ring R =
S/I where S is a polynomial ring. The downside of this version is that
the running time is much longer than the other.
