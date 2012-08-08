---
title: 5 things I wish I knew WF2012
permalink: wiki/5_things_I_wish_I_knew_WF2012/
layout: wiki
---

Alexandra Seceleanu
-------------------

-   [listLocalSymbols](http://www.math.uiuc.edu/Macaulay2/doc/Macaulay2-1.4/share/doc/Macaulay2/Macaulay2Doc/html/_list__Local__Symbols.html) -
    display of local symbols and their values is very helpful for
    debugging
-   PackageImports and PackageExports will replace needsPackage in
    version 1.5
-   never type use R inside a package (it will potentially rewrite the
    user's variables)

Adam Boocher
------------

1.  To help with debugging, if you want to print something to the screen
    while running, you can do
    -   \<\< L \<\< endl;
    -   (The \<\< prints to the screen, and endl is a line break)
2.  for i from 1 to 5 list ( if i ==1 then continue else i)
    -   This code is just like apply, although it has the option to use
        "continue" to not add an element to the list.
3.  The function drop(L,n) which drops the first (or last) n elements
    from a list depending on whether n is positive (or negative)

### Documentation for method with MonomialIdeal

` M = method()`  
` M Ideal = ...`  
` M MonomialIdeal = ...`

Is it possible to write documentation for both (M,Ideal) and
(M,MonomialIdeal)? - Zach

False alarm, sorry. This wasn't causing the problem. Rather, the problem
arose when I installed a function returning MonomialIdeal for a method
declared to have TypicalValue Ideal.

Maxim Arap
==========

-   One may store additional data in a ring. For example, if
    S=QQ\[x,y,z\], one may store additional information about this ring
    as follows: S\#info="useful info" and then access it later by
    S\#info.
-   Running M2 with option -q may get rid of unexpected warnings.

[Return to the main WF2012
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=WF2012_-_Main_Page)
