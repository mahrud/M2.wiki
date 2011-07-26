---
title: 5 things I wish I knew IMA2011
permalink: wiki/5_things_I_wish_I_knew_IMA2011/
layout: wiki
---

`peek loadedFiles  !!`

-   Brett Barwick
    -   If given a rational function field S = frac(R) for some
        polynomial ring R, one can recover R by using the command
            last S.baseRings

    -   In order to create a new polynomial ring within a method without
        implicitly invoking a **use** command (which changes the ring
        that the user was working with), one can use something of the
        form
             R = QQ(monoid [x,y]) 
