---
title: DG Algebras
permalink: wiki/DG_Algebras/
layout: wiki
---

A DG Algebra is simply a (nonnegatively Z-graded) algebra A, together
with a map d : A --\> A of degree -1 that satisfies the Leibniz rule.
The prototypical example that arises in commutative algebra is the
Koszul complex of a set of elements in a ring.

Some major steps have been made in producing a basic DG Algebra object.
A DGAlgebra is a HashTable with the following keys:

1.  A.ring : The ring over which you are defining the DG Algebra.
2.  A.algebra : The underlying algebra. Currently, a DG algebra must
    have an underlying algebra that is a (graded commutative) polynomial
    ring. This means that A.algebra is the tensor product of the
    exterior algebra on the set of odd variables and the symmetric
    algebra on the set of even variables.
3.  A.diff : A list that describes the differential of the variables.
4.  A.degreeList : A list of integers that gives the degrees of the
    variables.

...

Goal is to implement DG algebras of the form R<X> where X is a set of
graded commutative variables and R is a ring. Once this is done, then
proceed to compute a presentation of the algebra H(R<X>). Perhaps at
some point one can compute implement the construction of a minimal
Sullivan model of a DG algebra as well.

The reason to do this is twofold. First, one can write down all the data
for a resolution of k over a complete intersection using Tate's
resolution. Also, one can compute the Koszul homology algebra, which
provides interesting information regarding the singularity of the ring.
