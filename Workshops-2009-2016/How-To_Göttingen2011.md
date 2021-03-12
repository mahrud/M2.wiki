---
title: How-To Göttingen2011
permalink: wiki/How-To_Göttingen2011/
layout: wiki
---

Using SVN
---------

-   To do a check out of our current directory type  

svn co <svn://svn.macaulay2.com/Macaulay2/workshops/Goettingen-2011>  
on a command line. It will ask you to login and you should use the
information from Dan.

-   Once you have done a checkout as long as you are in the
    Goettingen-2011 directory the following will work.

<!-- -->

-   -   svn add --- add a file.
    -   svn delete --- delete a file.
    -   svn up --- Update your svn directory. This should be done OFTEN!
    -   svn ci -m "moved file from CC2010 to Goettingen2011" --- Check
        in changes you have made to files. This should also be done
        often. If you don't give the comment about the changes you made,
        then it will ask you.
    -   svn cp --- Copy files. You can use local addresses or server
        addresses.
    -   svn mv --- Move files. You can use local addresses or server
        addresses.

<!-- -->

-   add, delete, cp, mv, all require a checkin (ci) for the action to
    happen on the system.

Using the Debugger
------------------

This discussion looks at what happens when we load a file with these two
files and then use these functions.

` f:= x-> (`  
`    y:= x+1;`  
`    z :=1/y;`  
`    z)`

` g = t ->(`  
`    print f(t-10)`  
`    )`

With these functions if we execute g(10), Macaulay2 returns an error. At
this point, here are some useful things one can do.

First, the prompt changes to ii to indicate that you are in the
debugger.

` ii7: help`

This returns the debugger commands.

In this mode you can also:

-   type names of local variables and see what is going on.
-   if you are using emacs, place your cursor on one of the lines and
    then hit enter and it will carry you to the location in the file
    where the error occurred. It tries to put you as close as it can in
    the file to where the error occurred.
-   use end or ctrl-d (the eof character) to take you up one level to
    the function that called the most recent previous function that lead
    to the error --- it terminated the call to f, and took you --- to
    the function calling f and lets you see those local variables.
-   listLocalSymbols shows you the local symbols at the level where you
    are.

`listLocalSymbols`

Note:  
If you are inside f, you can see symbols local to f and f only. Then
when you do ctrl-d you can see g and local to g.

To set a break point in the function f put

` error "debug me" `

in the program where you want the breakpoint.  
You can then use return to get to next line and continue to keep going.

-   "Can you rewrite the value of y?" Yes, do y = 4 and then continue,
    but use caution.

Ask Dan & Mike 03/03/11
-----------------------

[transcript of
session](/wiki/Media:Goettingen-questions-and-answers.m2 "wikilink")

### Defining Rings inside of functions

-   Typing dictionaryPath shows you that the private dictionary of the
    user is not visible and what dictionaries are.

<!-- -->

-   To get x as the symbol of the user, getSymbol x works. For example:

` x := getSymbol "x"`

-   If we now do

` R := QQ[x_1..x_10]`

We have assigned a value to x without intending to --- this sets x. Note
if we type x\_3 we are told it is an indexed variable but if we type
value(x\_3) we see it is assigned to a value of the ring.

-   When writing a package we should, as a general standard, avoid the
    possibility of assigning any letters/variables the user might want.
    So to avoid the problem shown above type

`  R := QQ(monoid[x_1..x_10]) `

when making rings in functions in packages. So here we make the monoid
first and then the ring, and this is set up in a way that it does not
assign a value to x --- which is what we want. In this and really any
case, the best way to get at x\_2 as an element of the ring is to type
R\_(x\_2). This notation also helps when using non-numerical indices. It
is also possible to get this element by typing R\_1 (M2 counts from 0 in
this case), but the former is better when you don't know what order the
elements occur in the ring.

Another useful command is

` keys (monoid R).index `

This gives access to the variables in the ring you are looking at.

-   NOTE: If you assign a ring to a global variable it automatically
    assigns all the other variables to be global. So to be sure to not
    globally assign so as to not affect the symbols.

Summary:

1.  Make the monoid first.
2.  Be sure the ring is not globally defined.
3.  Use R\_(x\_2)

-   Depending on the needs of the package you can (should) make the
    variable(s) needed an optional argument for the user to set what
    variable is used.

<!-- -->

-   <b>Try to minimize the number of times you create rings as even the
    same arguments make different rings. </b>

<!-- -->

-   <b> symbols that are global to the file will not be garbage
    collected, so this should not be done. </b>

difference between symbol and getSymbol ??

### Making rings with the same variables over a new field

For example,

` R = QQ[a..d]`  
` S = (ZZ/101)(monoid R)  `

In this example S is a new ring with coefficient field ZZ/101, but
everything else about the two rings is the same (e.g. same degree
information, monomialOrder, etc.). To see a as an element of the new
ring, the user should use type

` use S`

The function use has some subtle properties explained in the next
section.

Another option is to use the function newRing. This allows you to
optionally change different features of the monoid, for example if you
want to change the monomial order. Check out the documentation on
newRing for all the options.

#### Explain the function use

This is for the user not really for functions. The reason is that "use"
of a ring R where R is from a user overwrites the users variables. As we
already mentioned, overwriting the user variables is to be avoided. If
you are sure to use the monoid construction when building rings, then
you avoid the overwriting problem and the user will still have access to
their ring and the ideal (or what ever) will live in the users ring.

#### More on new rings, changing coefficient fields/rings

What about tower rings and wanting to change the coefficient ring? For
example

` QQ[a][b][c]`

Write a little function.

` change = (R,k) -> ( `  
`          if isField R then k else (change (coefficientRing R,k))(monoid R))`

(Note this function is not really complete since it does not yet deal
with ZZ or quotient rings as the base ring, for example).

#### adding new variables to an existing ring

Here are some examples of different ways to do this with some
information about what happens in the process, so you have some ideas of
how to choose.

1.  R(monoid \[t\])

<!-- -->

1.  QQ\[gens R, t\] but this is bad if R happens to be a quotient ring.
    S = QQ\[keys(monoid R).index, t\] fixes that problem. It seems there
    should be something better.
2.  Take a tensor like R\*\*k\[t\] where k is an appropriate base ring.

-   In general changing the variable list will change the grading and
    the default is to bi-grade (multi-grade) the ring. In the case of
    tensor, if you add the option Join=\> false, then it will leave the
    new ring as singly graded.

<!-- -->

-   How do we get the maps associated with tensor product? I need to ask
    Dan this again.

NOTE: Making ring maps is usually better than substitute --- in fact
substitute makes a ring map itself, so every time you use substitute you
make a new ring map. If you make the ring map then you can use it
repeatedly without creating a new map. So substitute can be good for a
single usage, but maps are better for multiple usage.

Perspective from Mike: Ring variables are a hard thing to get right. You
want things to be easy on the user with variable names, but don't want
to trash user variables.

### Tensor Product of Modules

The best way to get an element from the tensor product of two modules is
as follows

`M = ZZ^3 `  
`N = ZZ^5`  
`M_0`  
`N_1`  
`M_0 ** N_1 `

To get the map that corresponds to an element of M, or N or M\*\*N is to
type (for example)

` first M_0`

### Types for GF 101 vs. ZZ/101

GF 101 and GF(101,2) are different types --- this way ZZ/101 is of the
same type whether you build ZZ/101 by typing it or GF 101.

-   One issue is a future implementation of ZZ/10, for example. This is
    possible now as ZZ\[\]/10 and this is a quotient ring and the
    feeling is also that ZZ/10 and ZZ/11 should be of the same type.

<!-- -->

-   However, GF of p should be different! as it has a primitive
    generator associated to it and that is a way to identify it! So
    there is a plan to work this out using the generator as a
    distinguishing element.

### Parallel Questions

We decided to schedule a separate session for this discussion.

[Return to the Main Göttingen2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=G%C3%B6ttingen2011_-_Main_Page)
