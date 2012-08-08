---
title: Ask Dan and Mike
permalink: wiki/Ask_Dan_and_Mike/
layout: wiki
---

This is a summary page of the Ask Dan & Mike Session.

The log is ![](AskDanAndMike.txt "fig:AskDanAndMike.txt")

Naming indexed variables and renaming and the namespace. Symbols and
strings print the same, but the class is different. It is also an issue
of which dictionary is available and/or being used. Type dictionaryPath
to see what dictionary path is used. mutable\\dctionaryPath shows which
dictionaries are writable. x = 3 is set in User\#"private dictionary"and
you can find this with dictionary symbol x. local x does assign x to any
dictionary. res lives in core.dictionary but we can shadow this since
the user dictionary comes first. Now suppose you are creating a new
package, at this point there is no user dictionary, the first dictionary
is now packageName\#"private dictionary". So suppose you want to make a
ring and export it to the user you have to go outside your environment
to get the variable and this is what getSymbol and vars do this.  
  
What is good programing practice for assigning names in a function,
package and for making variables in a ring?  
  
Use := within a function for naming to get local variables. In a
package, functions that are not exported are local regardless of how you
label them and if you always use = then debug with return all the
functions in the package and this does not  
  
For variable names in a ring --- this is the tricky one. (a) Always try
to give the user an option to choose the letter and (b) try to not
export the ring variables (e.g. don't do a use in the package or other
things that globally assign the ring variables) (c) use
coefficientRing(monoid \[ getSymbol "x"\]) does not assign the variables
(e.g. do a "use" of the variables) leave this up to the user ---
coefficientRing\[getSymbol "x"\] will do a use on the variable.) (d) if
you assign the ring to a global variable you also globally set the ring
variable, so avoid this.  
  
But now you need the variables in your functions, so what do you do?
Some options (a) you know the index in the ring so R\_0 gives you what
you need. (b) Use the HashTable for the ring to access the variables and
do R\_(symbol r\_2).  
  
hash symbol x, hash global x give the "serial" numbers for the
symbols.  
Primary decomposition over the algebraic closure of QQ? In Singular, we
don't have it yet. Does anyone know the paper that has it? It would be
good for someone to do this.  
  
aa := getSymbol "bb" creates two symbols, aa is local and bb is
global.  
  
I have a ring and I need some additional information. I'm told I can add
a key to the HashTable, but can I do that do Module? No. The following
are all immutable RingElement, Module, Ideals, so that these can be keys
in a HashTable, where as rings are mutable. This is done because we want
to be able to examine and compare the first list, but we decided that
the rings use different data structures, etc. so it is o.k. to leave
them as mutable. For Modules and Ideals, we can add something to the
cache, but this won't be seen during something like unique. We also
leave rings mutable to collect things like a GB for quotient rings.  
  
If I have Q\[x\] and I want Q\[x,y\], but want M2 recognize that x is
from the first ring. Several ways, (1) R = Q\[x\] then R\[y\], but this
has a default monomial ordering and you might want a different one, so
you need to think this through. You can change the order. You can also
use flattenRing to have it look like Q\[x,y\]. (2) Tensor product,
Q\[x\]\*\*Q\[y\] also does it. What is the difference?  
  
Using degrees vs. weights with respect to minimal resolution. If you
give degrees to make something homogeneous you will get the minimal res,
but if you give them as weights in the monomial ordering instead, it may
not. On the todo list is a "minimalizing" of resolutions.  
  
The weights option in betti gives the strands.  
  
If you have ideas about presentation of multigraded info, let them
know.  
  
C is the complex, C\_3 gives the third module and degrees C\_3 gives
list of all the multidegrees. Peek of the betti table does it also. 3
things in the keys, first is dimension then the multidegree and the
third is the weights.  
  
Bug --- monomialIdeal to the 0th power gives an error. It seems to be
fixed now.  
  
debugging M2: Hit return on the error line and it goes to the error in
your file. debug packageName and that makes the private dictionary of
the package on the path and makes the global unexported functions
available to you. If you want to test an unexported function you need to
include the function debug packageName in the test.  
  
You might want to play with your init.m2 file. There are some examples
of possible changes in the file. To find it, look in the sample file
from the session. Right now indent-level is not customizable this way,
but easy to change in e-macs with (setq M2-indent-level 3) in your
.emacs file. Another good one for your .emacs file is using f9 to get at
previous functions with that start with certain characters. do
(global-set-key \[f9\] 'comint-previous-matching-input-from-input)  
  
Can I run emacs on my machine and M2 on a server somewhere else? C-u
F12, then change the line to match the path at your distance server,
e.g. ssh computer (for a bit more see the file in the svn WFU-2012
folder). You can also use F11 to send things to all kinds of buffers if
you globally set it with (global-set-key \[ f11 \] 'M2-send-to-program),
then with C-u F11 you can indicate which buffer you want to send to. One
issue is loading files --- you need to have them in the appropriate
dropboxes, not just locally.

[Return to the Main WF2012
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=WF2012_-_Main_Page)
