---
title: Parallel Toolbox
permalink: wiki/Parallel_Toolbox/
layout: wiki
---

Based on what is here [Parallelization](/wiki/Parallelization "wikilink"), I
started to write some functions like a parallel apply and scan.

Code will be in svn/parallel

-   Observations / Bugs
    -   There seems to be some significant internal overhead. Having a
        second CPU allows 10-30% speed-up for me.
    -   Trying to compute the GB for a single ideal in two separate
        threads makes M2 crash
