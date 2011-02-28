---
title: Bugs Göttingen2011
permalink: wiki/Bugs_Göttingen2011/
layout: wiki
---

If L = {2,4,8} then L/2 returns a list of rationals {1,2,4} but L//2
doesn't work -- it should be the same as apply(L, i-\> i//2)

Bugs with ker
-------------

<tt> B = QQ\[\] --B = QQ also gets an error, though less spectacular

A = QQ\[x\]

f = map(B,A,matrix({{0\_B}}))

g = map(B^1,A^1,f,matrix({{1\_B}}))

ker g </tt>

<b>Output:</b> Crashes.

<tt> B = QQ\[\]

S = B\[\]

A = B\[y\]/ideal(y^3)

f = map(S,A,matrix({{0\_S}}))

g = map(S^1,A^1,f,matrix({{1\_S}}))

ker g </tt>

<b>Output</b>: 0, which is not the kernel of this map!
