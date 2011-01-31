---
title: Parallelization
permalink: wiki/Parallelization/
layout: wiki
---

Work on parallel applications of Macaulay 2 has been ongoing and still
needs much work. In this workshop the focus is likely to be on
parallelizing some of the core algorithms.

Notes on how to use parallel code in Macaulay 2:

Important: Currently Parallel functionality with the task system is
currently only enabled in trunk.

The task system schedules functions and inputs to run on a preset number
of threads. The number of threads to be me used may be changed as
follows.

`   i1 : getAllowableThreads()`  
`   o1 = 2`  
`   i2 : setAllowableThreads(8)`  
`   i3 : getAllowableThreads()`  
`   o3 = 8`
