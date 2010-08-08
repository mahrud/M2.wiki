---
title: Cayley Factorization
permalink: wiki/Cayley_Factorization/
layout: wiki
---

It might be nice to have code written for bracket algebra manipulations
as well as Cayley factorizations. For background check out:

"Cayley Factorization" by Neil White and Tim McMillan:
<http://www.ima.umn.edu/preprints/Jan87Dec87/371.pdf>

Algorithms in Invariant Theory by Bernd Sturmfels.

Cayley Factorization:

Input: Bracket polynomial P (rank d, n points)

Output: "polynomial" in "n points" with meet and join operations, or
"polynomial" in Plucker coordinates Grassmannians (k,n), 0 \<= k \<= n,
with meet operations.

Step 1 goal: To find all atomic extensors of P, by "substituting"
variables (ring homomorphism) and keeping track of equivalence classes.
