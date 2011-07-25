---
title: Bugs IMA2011
permalink: wiki/Bugs_IMA2011/
layout: wiki
---

Bug with methods
----------------

Methods from files which error store the input symbol globally. To see
this, create a file and put a method which will error in it. For
example, the file "errMaker.m2":

    errFunc = method();
    errFunc ZZ := p -> error("");

In Macaulay2, load the file and call it. Suddenly p is populated:

    load "errMaker.m2";
    errFunc 42;
    p

This only seems to work if the environment is not in debugging mode
<b>and</b> if the method is loaded from a file and not typed into the M2
manually.
