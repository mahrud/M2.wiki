---
title: Weakly and strongly stable monomial ideals
permalink: wiki/Weakly_and_strongly_stable_monomial_ideals/
layout: wiki
---

This group will need to discuss, as many others, what to focus on. Here
are two possible directions (maybe both or others can be pursued).

Develop an algorithm (in Macaulay2) which will list all saturated
strongly stable (Borel fixed) ideals in a polynomial ring with a given
number of variables which have a fixed Hilbert polynomial. The goal
would be to streamline this work and develop it into a package with
other features.

An idea of Caviglia's allows one to compute regularity of a monomial
ideal in a characteristic-free setting very quickly. This is related to
being borel-fixed and strongly stable, but slightly more general. M2
could implement an "isWeaklyStable" command and compute the regularity
when it returns true.
