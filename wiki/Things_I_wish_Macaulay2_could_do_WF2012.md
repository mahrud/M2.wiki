---
title: Things I wish Macaulay2 could do WF2012
permalink: wiki/Things_I_wish_Macaulay2_could_do_WF2012/
layout: wiki
---

Methods with more than four arguments. - Zach

nextPartition
-------------

nextPartition, for looping over partitions of an integer without storing
all of them. Similarly, nextPermutation. - Zach

======================== You could use something like:

permutationByIndex = (L,i) -\> (

`   if #L <= 1 then return L;`

`   k := (#L - 1)!;`

`   j := i % k;`

`   l := round((i - j)/k); -- i = l * #L! + j`

`   prepend(L#l, permutationByIndex(drop(L, {l,l}), j))`

)

This picks out the ith permutation of a list L (modulo \|L\|!). I'd bet
you could do something similar for partitions. -Gwyn
========================

Implemented and added to Wake Forest SVN directory, see also
![](nextPartition.m2 "fig:nextPartition.m2") - zach

Sum of partitions
-----------------

Could we please add a method for sum of partitions, e.g.,

` sum Partition := P -> sum toList P`

zach

check package
-------------

It would be nice if checking a package would, after all tests, say which
tests had errors (not only how many errors there were). - zach

[Return to the main WF2012
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=WF2012_-_Main_Page)

autoComplete information on method/function inputs
--------------------------------------------------

If I begin to type a command in Macaulay2, I can type tab to
autocomplete it. If there is more than one option, it gives me a list.
I'd like the following:

Suppose I type a method followed by a parenthesis, and then hit tab (or
another key/combo)

myMethod(<tab>

I would like Macaulay2 to tell me the list of valid inputs for myMethod(

Karl
