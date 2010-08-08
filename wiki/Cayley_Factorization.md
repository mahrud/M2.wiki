---
title: Cayley Factorization
permalink: wiki/Cayley_Factorization/
layout: wiki
---

It might be nice to have code written for bracket algebra manipulations
as well as Cayley factorizations. For background check out:

-   "Cayley Factorization" by Neil White and Tim McMillan:
    <http://www.ima.umn.edu/preprints/Jan87Dec87/371.pdf>
-   *Algorithms in Invariant Theory* by Bernd Sturmfels.

Cayley Factorization Algorithm
------------------------------

<b>Input:</b> Bracket polynomial P (rank d, n points)

<b> Output:</b> "polynomial" in "n points" with meet and join
operations, or "polynomial" in Plucker coordinates Grassmannians (k,n),
0 \<= k \<= n, with meet operations.

**Step 1:** To find all atomic extensors of P.

INPUT:(element of Grassmannian ring P, d, n) OUTPUT: list of lists
AtomicExt containing equivalence classes of points of rank d.

**Step 2:** Factor out step (d+1)-extensors. INPUT: AtomicExt (from Step
1) OUTPUT: (List of step (d+1)-extensors, P')

For every step d+1 extensor, apply:

INPUT:(P,E = step d+1 extensor) OUTPUT: P' such that P = E meet P'

Permute indices and straighten Re-permute indices.

**Step 3:** Factor out pairs E meet F

Apply this to all pairs of atomic extensors E,F, with steps k,l, found
in Step 1, s.t. k+l \> d. Straighten w.r.t. linear order having E and F
at the beginning, and check the first 2 variables in each monomial.
