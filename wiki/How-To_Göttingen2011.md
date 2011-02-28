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

1.  With these functions if we execute g(10), Macaulay2 returns an
    error. At this point, here are some useful things one can do.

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

Note:  
If you are inside f, you can see symbols local to f and f only. Then
when you do ctrl-d you can see g and local to g.

To set a break point in the function f put

` error "debug me" `

in the program where you want the breakpoint.  
You can then use return to get to next line and continue to keep going.

-   "Can you rewrite the value of y?" Yes, do y = 4 and then continue,
    but use caution.
