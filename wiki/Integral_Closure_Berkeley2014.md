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
