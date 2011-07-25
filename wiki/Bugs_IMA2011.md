---
title: Bugs IMA2011
permalink: wiki/Bugs_IMA2011/
layout: wiki
---

-   \[dcook\] I found a bug. Methods from files which error store the
    input symbol globally.
    -   Create a file and put a method which will error in it. For
        example, the file "errMaker.m2":  
        <b>errFunc = method(); errFunc ZZ := p -\> error("");</b>
    -   In Macaulay2, load the file and call it. Suddenly p is
        populated:  
        <b>load "errMaker.m2"; errFunc 42; p</b>
    -   This only seems to work if the environment is not in debugging
        mode <b>and</b> if the method is loaded from a file and not
        typed into the M2 manually.
