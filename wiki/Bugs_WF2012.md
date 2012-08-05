---
title: Bugs WF2012
permalink: wiki/Bugs_WF2012/
layout: wiki
---

Tests fail on warning
---------------------

If package A loads packages B and C both of which export the same symbol
S, a warning is issued. When this occurs in a test, the test fails. This
makes it impossible for package A to include tests of itself (that start
with needsPackage("A") ). See minimal example in attached files. - Zach

![](TestError.m2 "fig:TestError.m2") - ![](Dummy1.m2 "fig:Dummy1.m2") -
![](Dummy2.m2 "fig:Dummy2.m2")
