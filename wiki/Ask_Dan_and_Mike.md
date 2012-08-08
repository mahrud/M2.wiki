---
title: Ask Dan and Mike
permalink: wiki/Ask_Dan_and_Mike/
layout: wiki
---

This is a summary page of the Ask Dan & Mike Session.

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
  

[Return to the Main WF2012
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=WF2012_-_Main_Page)
