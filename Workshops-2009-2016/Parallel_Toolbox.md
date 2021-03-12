---
title: Parallel Toolbox
permalink: wiki/Parallel_Toolbox/
layout: wiki
---

Based on what is here [Parallelization](/wiki/Parallelization "wikilink"), I
started to write some functions like a parallel apply and scan.

Code will be in svn/parallel

-   TODOLIST
    -   ~~Check performance for enginge code~~ (gb.m2)
    -   ~~Check performance for toplevel code~~ (toplevel.m2)
    -   Check a more complicated example of dependencies (deptest.m2)

<!-- -->

-   Observations / Bugs
    -   Toplevel code parallelized **great** (check toplevel.m2)
    -   With enginge code ('gb') there are problems. Having a second CPU
        allows 10-30% speed-up for me.
    -   Trying to compute the GB for a single ideal in two separate
        threads makes M2 crash
    -   Trying to use pscan as a drop-in replacement for scan in
        Binomials.m2 was not successful.

` /usr/share/Macaulay2/Core/ofcm.m2:279:25:(1):[14]: error: unknown engine error`  
` /usr/share/Macaulay2/Core/methods.m2:98:83:(1):[13]: --back trace--`  
` /usr/share/Macaulay2/Core/orderedmonoidrings.m2:308:56:(1):[11]: --back trace--`  
` Binomials.m2:249:11:(3):[10]: --back trace--`  
` /usr/share/Macaulay2/Core/methods.m2:112:80:(1):[9]: --back trace--`  
` /usr/share/Macaulay2/Core/option.m2:8:8:(1):[8]: --back trace--`  
` Binomials.m2:814:16:(3):[7]: --back trace--`  
` Binomials.m2:790:17:(3):[7]: --back trace--`  
` /usr/share/Macaulay2/Core/methods.m2:112:80:(1):[6]: --back trace--`  
` /usr/share/Macaulay2/Core/option.m2:8:8:(1):[5]: --back trace--`  
` Binomials.m2:1309:11:(3):[4]: --back trace--`

[Return to the Göttingen2011 Projects
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Projects_G%C3%B6ttingen2011)
[Return to the Main Göttingen2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=G%C3%B6ttingen2011_-_Main_Page)
