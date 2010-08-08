---
title: Cayley Factorization
permalink: wiki/Cayley_Factorization/
layout: wiki
---

It might (would?) be nice to have code written for bracket algebra
manipulations as well as Cayley factorizations. For background check
out:

-   "Cayley Factorization" by Neil White and Tim McMillan:
    <http://www.ima.umn.edu/preprints/Jan87Dec87/371.pdf>
-   *Algorithms in Invariant Theory* by Bernd Sturmfels.

Cayley Factorization Algorithm
------------------------------

<b>Input:</b> Bracket polynomial P (rank d, n+1 points)

<b> Output:</b> "polynomial" in "n points" with meet and join
operations, or "polynomial" in Plucker coordinates Grassmannians (k,n),
0 \<= k \<= n, with meet operations.

**Step 1:** To find all atomic extensors of P.

`INPUT:(element of Grassmannian ring P, d, n)`  
`OUTPUT: list of lists AtomicExt containing equivalence classes of points of rank d.`

**Step 2:** Factor out step (d+1)-extensors.

`INPUT: AtomicExt (from Step 1)`  
`OUTPUT: (List of step (d+1)-extensors, P')`

`For every step d+1 extensor, apply:`

`INPUT:(P,E = step d+1 extensor)`  
`OUTPUT: P' such that P = E meet P'`

`Permute indices and straighten`  
`Re-permute indices.`

**Step 3:** Find a factor E meet F

`INPUT: (AtomicExtensor from Step 1, P' = output of Step 2)`  
`OUTPUT: (E, F)`  
`For every pair E,F in AtomicExt such that E is of step k < d+1 and F is of step l < d+1 and k+l > d+1.  Permute with E and F first.  Check the condition that for each monomial (tableaux) that E comes first and then F comes next.  If true, re-permute and out put (E,F).  `

""Step 4:""
