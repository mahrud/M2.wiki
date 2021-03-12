---
title: Monomial Ideals and related Homological and numerical Invariants
permalink: wiki/Monomial_Ideals_and_related_Homological_and_numerical_Invariants/
layout: wiki
---

Eduardo has recent results for fast computations of numerical invariants
for monomial ideals and this group might focus on implementation of such
algorithms.

The basic algorithm is based on computing the support of the mapping
cone resolution (computed using Mayer-Vietoris trees), which is not
always minimal, but gives normally quite some information about the
homological invariants of the ideal.

The basics of this algorithm are described in

-   [Computing the support of monomial iterated mapping cones, JSC in
    press, 2010.](http://www.sciencedirect.com/science?_ob=ArticleURL&_udi=B6WM7-509XPT0-1&_user=10&_coverDate=06%2F16%2F2010&_rdoc=26&_fmt=high&_orig=browse&_srch=doc-info(%23toc%236927%239999%23999999999%2399999%23FLA%23display%23Articles)&_cdi=6927&_sort=d&_docanchor=&_ct=30&_acct=C000050221&_version=1&_urlVersion=0&_userid=10&md5=9c1c2237ce4d088142827c7a61735c89)
-   [Multigraded Betti numbers without computing minimal free
    resolutions, AAECC
    20(5-6), 2009.](http://www.springerlink.com/content/u849l03819776jr2/?p=9a2bb5dca158426db4e98f73f8fcfc7c&pi=7)

The idea is very simple and quite easy to implement.

Some things that the group could consider:

-   The adequate data types for Mayer-Vietoris trees, how to associate
    one to a monomial ideal once we have computed the tree, so that it
    doesn't need to be computed again to obtain the invariants. I would
    like to know how this can be done in Macaulay2 (Eduardo)
-   The algorithms are really very simple, so that it would be worth
    trying to implement them at C++level, so that they can be efficient.
    I would like to know if and how this can be done in Macaulay2
    (Eduardo)

<h4>

List of work to do in this project-package

</h4>
<h5>

Main functions

</h5>

-   <strong>Creating a Mayer-Vietoris tree</strong>: Receives a monomial
    ideal, gives the relevant nodes of its Mayer-Vietoris tree
    -   Done! (Sunday) Functions: MVT(I), relevantNodes(M). Where I is a
        monomial ideal, M is a Mayer-Vietoris tree
-   <strong>Extracting information from the tree</strong>: The repeated
    and non-repeated generators of relevant nodes
    -   Done! (Monday)
-   Obtaining invariants of the ideal from the tree:
    -   <strong>Projective dimension (or bounds)</strong> -- Done!
        (Tuesday)
    -   <strong>Regularity (or bounds)</strong> -- Done! (Tuesday)
    -   <strong>(pseudo) Betti diagram</strong> -- Done! (Wednesday)
-   <strong>Refine the tree</strong> (reduce the list of repeated
    multidegrees) -- Done! (Wednesday)

<h5>

(future) Extensions

</h5>

-   Do a version that computes the full resolution
-   Specializations of the original algorithm to compute Euler
    Characteristic and Irreducible Decompositions
-   Implement different strategies for pivot selection when constructing
    Mayer-Vietoris trees

<h5>

Versions that we plan to do

</h5>

There are two types of uses of Mayer-Vietoris trees that we can think of
at the moment:

1.  People who want to see what a Mayer-Vietoris tree of an ideal looks
    like, to do some reasoning about the ideal, the structure and
    minimality of its cone resolution, will find this package useful.
    Typically, the ideals they will use will be rather small (otherwise
    the output itself will be huge). For this, the MayerVietorisTrees
    package as it stands at the end of the workshop is perfectly usable
    and will provide all the information they want.
2.  Someone may have a really big ideal for which it is impossible to
    compute (in reasonable time) the minimal free resolution, and hence
    the usual methods can't provide information about its invariants
    (such as Betti numbers). This usage of Mayer-Vietoris trees will
    need a *fast* algorithm. This level of efficiency can only be
    achieved if most of the important computations are done in the
    engine, at a C++ level. So far, we have not implemented anything in
    the engine yet. There is a CoCoALib implementation in C++ that shows
    the difference between the two levels of implementation.

-   Version 0: Slow but clearly works
-   Version 1: Improvements looking for efficiency (without sacrifying
    too much clarity)
-   Further versions: transfer the important bits to C++ code

<!-- -->

[Return to the CC2010 projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_CC2010)
[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
