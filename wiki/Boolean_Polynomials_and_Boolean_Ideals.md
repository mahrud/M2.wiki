---
title: Boolean Polynomials and Boolean Ideals
permalink: wiki/Boolean_Polynomials_and_Boolean_Ideals/
layout: wiki
---

Continuing work on a Gröbner basis algorithm with Boolean polynomials
over Boolean rings. The top-level M2 code is slow, but the C++ code is
fast Right now, the code only computes a GB. We need to implement
algortihms to compute resolutions, number of solutions, and other
computations that use Boolean ideals. It would also be good to implement
an F4-type Boolean GB algorithm to try to improve the speed and, if
possible, to extend the Boolean algorithm to an algorithm that computes
over Boolean rings that are direct products of F₂’s. This has
applications for hashing algorithms and Sudoku.

We need to try different monomial orders, so far Lex is the only
implemented order.
