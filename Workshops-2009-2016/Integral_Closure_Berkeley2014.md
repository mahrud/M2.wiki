---
title: Integral Closure Berkeley2014
permalink: wiki/Integral_Closure_Berkeley2014/
layout: wiki
---

Macaulay2 has an integralClosure(I) method in the IntegralClosure
package that takes the standard global monommial ordering approach of
producing a Rees algebra and computing its integral closure.

This project is to write a package using an approach based on a local
monomial ordering and a non-homogeneous algebra akin to the Rees algebra
to produce a local version of the integral closure as an alternative
view of the subject.

What is needed is: 1) code for the basic integral closure computation
(done in 2012 using qth-power methods), 2) code for the non-homogeneous
algebra, 3) documentation and retesting to put it into package form, 4)
lifting positive characteristic results to char 0.

------------------------------------------------------------------------

At the workshop, we 1) put the existing code into Package form with
documentation and the existing test examples; 2) started code for
lifting results to char 0; and 3) started code for the non-homogeneous
rees algebra.

In addition, errors in the standard algorithm in the IntegralClosure
Package were cleared up, with the help of Mike Stillman, who is
responsible for said package. It will now return correct generators for
the Rees Algebra that generates the closures of all powers of the input
ideal.

I would have to say this was more than I had expected to get done
(perhaps less than could have been done in a perfect world), and gives a
much better projected completion date than would otherwise have been
been possible.

Thanks to Nicholas Armenoff and Mike Stillman for their help at the
workshop (and future help in completing this). Doug Leonard
