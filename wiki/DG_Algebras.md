---
title: DG Algebras
permalink: wiki/DG_Algebras/
layout: wiki
---

Some major steps have been made in producing a basic DG Algebra object.
A DGAlgebra is a HashTable with the following keys:

Goal is to implement DG algebras of the form R<X> where X is a set of
graded commutative variables and R is a ring. Once this is done, then
proceed to compute a presentation of the algebra H(R<X>). Perhaps at
some point one can compute implement the construction of a minimal
Sullivan model of a DG algebra as well.

The reason to do this is twofold. First, one can write down all the data
for a resolution of k over a complete intersection using Tate's
resolution. Also, one can compute the Koszul homology algebra, which
provides interesting information regarding the singularity of the ring.
