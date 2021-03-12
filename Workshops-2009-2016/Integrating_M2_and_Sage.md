---
title: Integrating M2 and Sage
permalink: wiki/Integrating_M2_and_Sage/
layout: wiki
---

Visit [Sage homepage](http://www.sagemath.org) for more information on
it. There are links in its top-right corner to public notebook servers
allowing you to use Sage without actually installing it.

Initial stage and some noticed bugs.
------------------------------------

1.  Macaulay2 via Sage notebook. Noticed problems: "help matrix" seems
    to break the interaction at the beginning of examples, <TAB>
    completion does not include functions from loaded packages.
2.  Macaulay2 via Sage command macaulay2("Macaulay2-code"). Noticed
    problems: "help matrix" still breaks the interaction.
3.  Specialized commands:
    1.  macaulay2.help("matrix") works fine.
    2.  S = macaulay2.ring('ZZ/101', '\[t\_1 .. t\_9, u\_1 .. u\_9\]')
        does not work, error message contains IN:sage0=ZZ/101\[symbol
        t..symbol 9, MonomialSize=\>16, MonomialOrder=\>Lex\];
    3.  S = macaulay2("ZZ/101\[t\_1 .. t\_9, u\_1 .. u\_9\]") does work
        and prints S as a polynomial ring, but view(S) typesets "sage1"
    4.  For a matrix m\[1,2\] does not work.
    5.  <TAB> completion for Macaulay2 objects does not include
        functions from loaded packages, but does include all the other
        stuff, including irrelevant.

Goals.
------

1.  Fix some bugs.
2.  Make smart <TAB> completion: show only usable methods and show
    methods from loaded packages. <s>(Cache results between sections if
    this is taking too long?)</s>
3.  Make a wrapper for NormalToricVariety allowing work without explicit
    usage of Macaulay2 commands.

Results.
--------

1.  Productive discussions!
2.  Fixed an interface bug with long input.
    [1](http://trac.sagemath.org/sage_trac/ticket/5467)
3.  <s>Fixed an interface bug with returns from Macaulay2 help command.
    [2](http://trac.sagemath.org/sage_trac/ticket/7882)</s>
4.  <s>Fixed an interface bug related to comment lines.
    [3](http://trac.sagemath.org/sage_trac/ticket/7888)</s>
5.  Made the interface more robust. In particular, two bugs above
    disappear. [4](http://trac.sagemath.org/sage_trac/ticket/7897)
6.  Dynamic <TAB>-completion works: new methods become visible and only
    usable methods are visible for objects.
    [5](http://trac.sagemath.org/sage_trac/ticket/7915)

Demo worksheets.
----------------

These are the worksheets (sws links) from the last day presentation and
their printouts (pdf links), which do not look quite as good as actual
worksheets.

-   Using Macaulay2 inside of Sage notebook:
    [sws](/wiki/Media:M2_via_notebook.sws "wikilink")
    [pdf](/wiki/Media:M2_via_notebook.pdf "wikilink")
-   Using Macaulay2 from Sage code for real interaction:
    [sws](/wiki/Media:M2_via_interface.sws "wikilink")
    [pdf](/wiki/Media:M2_via_interface.pdf "wikilink")
