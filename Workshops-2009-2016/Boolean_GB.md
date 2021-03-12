---
title: Boolean GB
permalink: wiki/Boolean_GB/
layout: wiki
---

Boolean Gröbner Basis
---------------------

Compute Gröbner Basis over F2\[x\]/\<x^2+x\>

We use a bit-wise representation of polynomials. Since x^2 = x, by using
bit-wise operations we don't have to do a complex reduction. Our goal is
to be faster than the current implementation. For demonstration
purposes, we first implement a class for the bit-wise represented
polynomials in M2, which later should be rewritten in C.

Applications

1.  Sudokus (Beth)
2.  Gene Regulatory Networks (Franzi)
3.  Sat (Samuel)
4.  Exact cover problems
5.  Hashing Algorithms

Compute Boolean Gröbner Basis for ideal I, by adding Field Polynomials
FP (x^2 + x) to I, and modding FPs out at the end.

-   Representation: xy + yz + z is represented by 110-011-001 in the
    ring with 3 variables x,y,z
-   Multiplication is bitwise OR, Addition is concatenation and
    elimination of duplicate pairs
-   Implement Class Brp in BitwiseRepresentationPolynomials.m2
    1.  <s>addition, multiplication, division for Brps</s>
    2.  <s>package format, including tests</s>
    3.  <s>Mock class to get started, later polynomials will be
        represented by integers (e.g., 15 = 1111=xyzw) (in engine)</s>

<!-- -->

-   Implement Buchberger's algorithm on Brps, BuchbergerForBrp.m2
    1.  use bit-wise operations when computing S-polynomials
    2.  use bit-wise operations when making reductions
    3.  use special rules to compute S(x^2+x, f) (x^2 cannot be
        represented as Brp)

**Next Steps**

-   write a functional test, input list of polynomials, output Gröbner
    Basis
-   <s>write a test for SPolynomials</s>
    1.  <s>for FPs</s>
    2.  <s>for not FPs</s>
-   in BuchbergerForBrp.m2
    1.  <s>HashTable for list of GB Polynomials</s>
    2.  <s>SPolynomial Computation</s>
    3.  <s>Reduce of S via G</s>
    4.  <s>Minimize G</s>
-   <s>Generate HTML Documentation</s>
-   <s>remove brpOR because it's the same as multiplication, obsolete
    because rewritten in C++</s>
-   upload presentation to Wiki
-   <s>UpdatePairs: implement also Buchberger's firsta criterium (also
    known as the chain-criteria) for useless pairs.</s>
-   implement other kinds of orderings than pure Lex (perhaps not
    necessary since we plan to put the code in the engine) - naive first
    solution is to use rsort to sort the brp:s.
-   <s>Perform a full reduction of a polynomial instead of only
    topreducing it during the BB-algorithm. </s>

*' Optimizing the M2 code (perhaps not necessary since we plan to put
the code in the engine)*'

-   <s>Use MutableHashTables instead of Lists for representing
    polynomials. obsolete</s>

Mathematical background
-----------------------

The reason that we are working modulo x^2+x is that we are only
interested in the rational solutions. Below we motivate this.

The variety of an arbitrary ideal I of F\_p\[x\_1,...,x\_n\] may contain
non-rational points. But the variety of I + J, where J = (x\_1^p -x\_1,
..., x\_n^p - x\_n) contains only rational points. To see this, suppose
that (a\_1, ..., a\_n) is a point on the variety. Then a\_i^p - a\_i = 0
and hence a\_i is in F\_p since x^p - x splits over F\_p\[x\]. We also
have the weak Nullstellensats although F\_p is not algebraically closed.
That is, V(I + J) is empty if and only if I + J = (1). This follows by
arguing that if I + J is not equal to (1) but V(I+J) does not contain
any rational points, then dim\_(F\_p)(F\_p\[x\_1,...,x\_n\]/(I+J)) \>0,
hence there is at least one solution (a\_1, ..., a\_n), where each a\_i
is in the closure of F\_p. But since each a\_i satisfies x\_i^p - x\_i,
this solution must be rational, which is a contradiction.

In our case (p = 2), we have f^n = f for an arbitrary element. Of
course, this is not the case in general - consider for instance
F\_3\[x\] and the ideal (x^2, x^3 -x) = (x\_2^2), for which
rad((x\_2^2)) = (x\_2).

Technical remarks
-----------------

**The computation of S(x\_i^2 + x\_i, f)**

We have discovered a nice formula for computing S(x\_i^2 + x\_i, f)
which we believe will have great impact on the speed of the algorithm.
We can suppose that x\_i divides the leading element l(f) of f (if it
does not, then x\_i^2 and l(f) are relatively prime and hence the pair
is redundant). Write f = x\_i h + g, where neither h nor g is divisible
by x\_i. Write also h = l(h) + tail(h). We have l(h)x\_i = l(f).

S(x\_i^2 + x\_i, f) = S(x\_i^2 + x\_i, l(h)x\_i + tail(h)x\_i + g)

l(h) (x\_i^2 + x\_i) - x\_i ( l(h)x\_i + tail(h)x\_i + g)
=========================================================

l(h)x\_i + tail(h)x\_i^2 + gx\_i

Reduce l(h)x\_i + tail(h)x\_i^2 + gx\_i by x\_i^2+x\_i to get l(h)x\_i +
tail(h)x\_i + gx\_i.

Reduce l(h)x\_i + tail(h)x\_i + gx\_i by f to get tail(h)x\_i + g +
tail(h)x\_i + gx\_i = g\_xi + g.

Hence S(x\_i^2 + x\_i, f) reduces to gx\_i + g with respect to x\_i^2 +
x\_i and f. (Of course, this does not mean that f can not be reduced
further).

So as soon as we encounter an S-polynomial which involves a field
polynomial, we perform this substitution rule. Notice that we have a
reduction to zero in the case when g = 0 in the decomposition.

Important: It is not the S-polynomial of S(x\_i^2 + x\_i, fx\_i +g) that
equals gx\_i +g, it is the *partial reduction* of an S-polynomial which
equals gx\_i +g.

**How to perform multiplication efficiently (important for the upcoming
C-implementation)**

Keeping the monomials in a polynomial sorted during a Gröbner basis
computation is important.

Since we have the rule x\_i^2 -\> x\_i implicit in our representation,
*multiplication will not respect the ordering*. For instance, the
polynomial x\_1 + x\_2 is sorted in decreasing order with respect to
pure Lex, but x\_1 \* (x\_1 + x\_2) = x\_1 + x\_1x\_2, which is not
sorted in decreasing order. If we perform a sort after each
multiplication, this would require comparing O(m log(m)) monomials (m is
the number of monomials in f). A better way is as follows.

Say that we want to multiply f by x\_i. Write f = hx\_i + g, where
again, x\_i does not divide h or g. Then x\_i f = hx\_i + gx\_i. Now,
since neither h nor g is divisble by x\_i, BOTH hx\_i and gx\_i are
sorted! So to obtain the sorted version of x\_if, we only need to merge
h\_xi and g\_xi. This is to prefer since merging two sorted lists is an
O(m)-operation. Notice that writing f as hx\_i + g is also an
O(m)-operation.

To perform the multiplication with a monomial, we have to iterate the
process above. In the case when the degree of the monomial is in
magnitude with log(m), then it might be a better choice to perform the
multiplication in the naive way, and then use an O(m log(m)) sort. In
practise however, m will be very large and the degree of the monomial we
will very small, indicating that the iteration process is the one to
prefer.

**Multiplication does not respect order, but reduction does**

Let f = lead(f) + second(f) + rest(f). Suppose that second(f) \|
first(g), where g is an element in the Gröbner basis. Let first(g) = m
second(f). Then, reducing f with g, we obtain lead(f) + m tail(g) +
rest(f) and it holds that lead(f) is greater than any monomial in m
tail(g).
