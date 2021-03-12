---
title: Macaulay 2 wish list
permalink: wiki/Macaulay_2_wish_list/
layout: wiki
---

-   **`Rings`` ``with`` ``gradings`` ``by`` ``torsion`` ``groups`` ``would`` ``be`` ``great`**` (René)`
-   **Implement a Quillen-Suslin algorithm:** (David Eisenbud)
      
    If M is a projective module over a polynomial ring k\[x1,..,xn\],
    the Quillen-Suslin Theorem asserts that M is free. However, given a
    presentation of M by generators and relations, it is not trivial to
    find a set of free generators. There is a Maple implementation:
    [1](http://wwwb.math.rwth-aachen.de/QuillenSuslin/), based on the
    first paper below (thanks to Bernd Sturmfels for the link).
    Algorithms for doing this are contained in the papers:

      

    -   **Logar, Alessandro; Sturmfels, Bernd**, Algorithms for the
        Quillen-Suslin theorem. J. Algebra 145 (1992), no. 1, 231--239.

    <!-- -->

    -   **Laubenbacher, Reinhard C.; Woodburn, Cynthia J.** A new
        algorithm for the Quillen-Suslin theorem. Beiträge Algebra Geom.
        41 (2000), no. 1, 23--31.

    and in the more general case of a module over a monomial ring in

    -   **Laubenbacher, Reinhard C.; Woodburn, Cynthia J.** An algorithm
        for the Quillen-Suslin theorem for monoid rings. Algorithms for
        algebra (Eindhoven, 1996). J. Pure Appl. Algebra 117/118 (1997),
        395--429.

    Potential Application: If A is a 2-dimensional ring with Noether
    Normalization k\[x,y\], then the integral closure B of A is a free
    module over k\[x,y\]. Current algorithms to produce module
    generators of B may produce sets of generators that are too large.
    An example is given by Doug Leonard at his
    site[2](http://www.dms.auburn.edu/~leonada), under "example of the
    qth-power algorithm with two free variables and a larger than
    expected module generating set". This is a module of rank 9, given
    with 10 generators. The desired algorithm would produce a
    9-generator presentation (with no relations.)  
    This suggestion will be implemented in the package QuillenSuslin.m2
    (Alexandra).

-   **`Implement`` ``a`` ``type`` ``Divisor`**` `
    `(this is done in the package Divisor.m2 (Florian and Krishna) )`

<!-- -->

-   Have **assert** take an optional argument, the error message in case
    it fails. Example: assert( 1 == 2, "D'Oh, 1 is not 2")  
    check package should then print something like (Franzi)

` stdio:47:3:(3):[0]: error: assertion failed, D'Oh, 1 is not 2`  
` /tmp/M2-64609-3.m2:0: (input file) error: ...`

-   double linked lists (Franzi). But I think you'd be happier with
    height balanced trees, and I've added that to my list of things to
    do (Dan).
