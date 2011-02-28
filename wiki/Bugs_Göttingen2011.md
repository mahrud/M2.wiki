---
title: Bugs Göttingen2011
permalink: wiki/Bugs_Göttingen2011/
layout: wiki
---

If L = {2,4,8} then L/2 returns a list of rationals {1,2,4} but L//2
doesn't work -- it should be the same as apply(L, i-\> i//2)

Bugs with ker
-------------

### Bug 1

    B = QQ[] --B = QQ also gets an error, though less spectacular
    A = QQ[x]
    f = map(B,A,matrix({{0_B}}))
    g = map(B^1,A^1,f,matrix({{1_B}}))
    ker g

<b>Output:</b> Crashes:

    -- SIGSEGV
    -- stack trace, pid 4596:
    level 0 -- return addr: 0x08065e95 -- frame: 0xb61a4df8
    level 1 -- return addr: 0xb7fe1400 -- frame: 0xb61a4e18
    level 2 -- return addr: 0x081bd6fd -- frame: 0xb61a53a8
    level 3 -- return addr: 0x081bd8f8 -- frame: 0xb61a5408
    ... (continues to level 39)

### Bug 2

    B = QQ[]
    S = B[]
    A = B[y]/ideal(y^3)
    f = map(S,A,matrix({{0_S}}))
    g = map(S^1,A^1,f,matrix({{1_S}}))
    ker g

<b>Output</b>: 0, which is not the kernel of this map!:

    i6 : ker g
    o6 = image 0
    o6 : A-module, submodule of A^1
