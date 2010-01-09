---
title: How-To
permalink: wiki/How-To/
layout: wiki
---

Thursday, January 7, 2010
-------------------------

You can get some information about using subversion at
<http://www.math.uiuc.edu/Macaulay2/Downloads/SourceCode/>, the manual
is at <http://svnbook.red-bean.com/> (I find this quite helpful), and
finally the subversion home page is <http://subversion.tigris.org/>

Here is a short tutorial of things you definitely need to know for this
workshop.

To get started, you should [create your
account](http://wiki.macaulay2.com/Macaulay2/index.php?title=Special:UserLogin&type=signup),
so you have permission to change pages on the wiki.

Then at a command line, in a directory of your choice, type

svn co -q
<svn://macaulay2.math.uiuc.edu/Macaulay2/trunk/M2/Macaulay2/packages/development/msri2010>

The command above will create a directory called msri2010. You should
work on packages in this directory. All directions after this assume you
are in the directory msri2010 (so make sure you change directories into
msri2010 before proceeding). If the package you want to work on is not
already in this directory, then you should add it by:

-   Place a copy of the package in this directory on your computer
-   type: svn add filename.m2
-   type: svn ci -m "adding filename.m2 to the directory"

The option -m "adding filename to the directory" leaves a message in the
log to others about what you did. Replace the string in quotation marks
my something appropriate.

If the package or file you want to work on is in the aim2009 directory,
and you want to move it (and its entire history of changes) to this one,
and you have write permission in the aim2009 directory (obtained by
attending that workshop), then the following command can be used:

-   svn mv ../aim2009/filename.m2 .

Before working on a file you should always update the directory and the
files in it using this command:

-   svn up

To check in changes, use the same command as above for checking in the
add

-   svn ci -m "brief comment on the changes I made"

If you need more help than this (like you created a conflict and need to
resolve it) then check out the manual!
