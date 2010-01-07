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

To get started, you should have a username and password from Dan. If
not, talk to Dan.

Then at a command line type

svn co -q
<svn://macaulay2.math.uiuc.edu/Macaulay2/trunk/M2/Macaulay2/packages/development/msri2010>

You should work on packages in this directory. All directions after this
assume you are in the directory msri2010. If the package you want to
work on is not already in this directory, then you should add it by

-   Place a copy of the package in this directory on your computer
-   type svn add filename
-   type svn ci -m "AT - adding filename to the directory"

The -m "AT - adding filename to the directory" leaves a message to
others about what you did --- the AT are MY initials, you should
actually use yours.

Before working on a file you should always update the directory using

-   svn up

To check in changes, use the same command as above for checking in the
add

-   svn ci -m "initials - the changes I made"

If you need more help than this (like you created a conflict and need to
resolve it) then check out the manual!
