---
title: Berkeley2014 "5 things I wish I knew"
permalink: wiki/Berkeley2014_"5_things_I_wish_I_knew"/
layout: wiki
---

As the workshop progresses, please make a short list of things that you
learned about Macaulay2 while at the workshop. These pages often contain
quite a few gems at the end of the week!

[Return to the Main Berkeley2014
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Berkeley2014_-_Main_Page)

Courtney Gibbons
----------------

-   The command **apply** has already changed my life; now I know
    **applyTable** (see the [applyTable
    Documentation](http://www.math.uiuc.edu/Macaulay2/doc/Macaulay2-1.6/share/doc/Macaulay2/Macaulay2Doc/html/_apply__Table.html)).
    This is useful for applying a function to nested lists.

<!-- -->

-   [macaulay2.com](http://macaulay2.com) brings you to the Macaulay2
    homepage

<!-- -->

-   This might be silly, but if you are using a Mac, you can still use
    f11 and f12 for Macaulay2 in emacs by requiring "fn" to use the f
    key functions (e.g., f11 lowers the volume). Go to System
    Preferences -\> Keyboard -\> Keyboard and check the box for "Use all
    F1, F2, etc. keys as standard function keys."

Branden Stone
-------------

-   Packages have an AuxiliaryFiles option that allows the user to
    include a directory with the package. See the [newPackage
    documentation](http://www.math.uiuc.edu/Macaulay2/doc/Macaulay2-1.6/share/doc/Macaulay2/Macaulay2Doc/html/_new__Package_lp__String_rp.html)
    for more info.
-   In order to get input from the user use the 'read' command. For
    example

`      ans = read "Would you like to continue? (y or n)"`  
`      if ans == "y" then print "keep doing your thing" else print "stop"`

-   There exists commands that allow you to manipulate files as well as
    test for existence. See the [file manipulation
    documentation](http://www.math.uiuc.edu/Macaulay2/doc/Macaulay2-1.6/share/doc/Macaulay2/Macaulay2Doc/html/_file_spmanipulation.html)
    for more info.

Robert Krone
------------

-   Manipulating data stored as matrices runs much faster than as nested
    lists (especially if it's sparse). For example instead of sorting a
    list of lists of integers, you can sort the columns of matrix.
