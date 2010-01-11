---
title: DG Algebras
permalink: wiki/DG_Algebras/
layout: wiki
---

A differential graded (DG) Algebra is simply a (nonnegatively Z-graded)
algebra A, together with a map d : A --\> A of degree -1 that satisfies
the Leibniz rule. The prototypical example that arises in commutative
algebra is the Koszul complex of a set of elements in a ring.

Some major steps have been made in producing a basic DG Algebra object.
A DGAlgebra is a HashTable with the following keys:

1.  A.ring : The ring over which you are defining the DG Algebra.
2.  A.algebra : The underlying algebra. Currently, a DG algebra must
    have an underlying algebra that is a (graded commutative) polynomial
    ring. This means that A.algebra is the tensor product of the
    exterior algebra on the set of odd variables and the symmetric
    algebra on the set of even variables. Eventually we will implement
    the underlying algebra to be a divided powers algebra, but some
    basic machinery for divided powers algebra must be completed first.
3.  A.diff : A list that describes the differential of the variables.
4.  A.degreeList : A list of integers that gives the degrees of the
    variables.
5.  A.cache : Some items will be cached after they are computed. The
    homologies are all that are cached at this time, but the
    differentials will soon be cached as well.

Some methods that have been implemented are given below. It is worth
mentioning that many of the below examples are only guaranteed to work
when H\_0(A) is the residue field of A.ring. Those that have this caveat
are marked below with a \* on the DGAlgebra argument.

1.  koszulAlgebraDGA(Ring) := (R) -\> Returns the Koszul complex of a
    set of generators of the maximal ideal of R as a DGAlgebra.
2.  koszulAlgebra(Ideal) := (I) -\> The same, but for a set of
    generators of an ideal.
3.  killCycles(\*DGAlgebra) := (A) -\> Options are StartDegree and
    EndDegree, defaulted to 1 and -1 respectively. The function starts
    looking at StartDegree for the first degree thereafter with
    nontrivial homology. Then a set of variables are added in one degree
    higher, and the differential on these new variables is defined to be
    a set of cycles that generate the homology as a vector space. The
    resulting DGAlgebra will no longer have homology in this degree,but
    the homology may have (and often will have) changed in higher
    degrees. This process is continued up until the EndDegree(if
    EndDegree is -1, then EndDegree = StartDegree).
4.  adjoinVariables(DGAlgebra,List) := (A, cycleList) -\> Adds new
    variables of the correct degree whose differential is given by
    cycleList.
5.  acyclicClosure(Ring,ZZ) := (R,N) -\> Produces a minimal free
    resolution of R up to homological degree N that has a structure of a
    DG algebra. It is computed by applications of the killCycles command
    on the successive outputs of koszulComplexDGA(R)
6.  polyHomology(DGAlgebra,ZZ) := (A,N) -\> Returns the Nth degree
    homology of the input DGAlgebra A.
7.  representativeCycles(DGAlgebra,ZZ) := (A,N) -\> Finds a set of
    cycles in degree N that generate the Nth homology as an A.ring
    module.
8.  homologyAlgebra(\*DGAlgebra,ZZ,ZZ) :=
    (A,genDegreeLimit,relDegreeLimit) -\> By the Leibniz rule, the
    cycles of the DGAlgebra Z(A) is a subring of A, and the boundaries
    B(A) of A are a DG Ideal of Z(A). Therefore, the homology H(A)
    carries the structure of a graded algebra. This routine finds (part
    of a) presentation of H(A) by finding all its algebra generators up
    to degree genDegreeLimit and (necessarily homogeneous) relations up
    to degree relDegreeLimit. The result is a quotient of a polynomial
    ring defined over the residue field of A.ring, and it has an entry
    in its cache that gives you the actual cycles in the DGAlgebra A
    that correspond to the variables in the presentation.

Some goals for the project during the remainder of the conference are:

1.  Cache the differentials.
2.  Finish the code that computes the whole homology algebra of a
    DGAlgebra provided all the generators of A are in odd degrees.
3.  Write a boolean function that returns whether the multiplication of
    H(A) is trivial or not.
4.  tateResolutionDGA
5.  taylorResolutionDGA
6.  ekResolutionDGA (Eliahou-Kervaire resolution of a Borel ideal is a
    DGA by Peeva)
7.  torAlgebra
8.  Can one write a function that determines if R is strong Golod or
    not? May not need DGAlgebras for this.
9.  Trivial Massey operations on a DGAlgebra?
10. Given a TMO on the homotopy fiber of a morphism R --\> S, construct
    the Golod resolution of k over R using this and the resolution of k
    over R
11. Change A.algebra from a polynomial ring to a divided powers algebra.
    Maybe rewrite how the code currently works to facilitate this change
    when it is ready.
12. Return the deviations (a-la Avramov in the Infinite Free Resolutions
    notes) of an input ring
13. Currently, if the ring is graded, that information is ignored in all
    the calculations. I would like to keep track of this eventually to
    get finer invariants; Notably the generators in the polynomial ring
    will have a bigrading: one from the homological degree, and the
    grading induced from the input ring.
14. I would like to make the calculation of the Koszul homology algebra
    of a ring smarter by using the knowledge of the homology from the
    built in code for the Koszul complex if possible.
15. Documentation!

Goal is to implement DG algebras of the form R<X> where X is a set of
graded commutative variables and R is a ring. Once this is done, then
proceed to compute a presentation of the algebra H(R<X>). Perhaps at
some point one can compute implement the construction of a minimal
Sullivan model of a DG algebra as well.

The reason to do this is twofold. First, one can write down all the data
for a resolution of k over a complete intersection using Tate's
resolution. Also, one can compute the Koszul homology algebra, which
provides interesting information regarding the singularity of the ring.
