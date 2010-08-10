---
title: How-To CC2010
permalink: wiki/How-To_CC2010/
layout: wiki
---

Ask Mike-Dan 8/10/10
--------------------

### Passing a sequence as input to a method.

Example

f Sequence := identity

f(a,b,c) fails as does f((a,b,c))

So here is what you do. Method has a dispatch option --- more about
dispatch is in the documentation.

g = method(Dispatch =\> Thing) g Sequence := identity g(a,b,c)

This works!

Having only one Thing for Dispatch means you want g to only look for 1
argument. There is a limit of 4 inputs --- reason is hardcoding in C.

if you do

g = method(Dispatch =\> {Thing, Type}) g(a,b)

returns an error since b is not a Type. g(a,ZZ)

now it has a problem with a, but not ZZ.

### functions with any number of arguments

h = (a) -\> -a

is a simple function where the () around the input variable a means you
really only want 1 argument, but

h = a -\> -a

will allow any number and type of arguments.

### How do you do optional arguments with method?

Subversion instructions
-----------------------

-- First you need to install "subversion" --this will give you a program
called svn. Macs already have this.

-- Now, make a directory to keep all the stuff from this workshop:

mkdir somedir

cd somedir

--Next you'll want to "check out" stuff that everyone has put into the
repository. The command is "co" and you use it as follows:

svn co <svn://svn.macaulay2.com/Macaulay2/workshops/Colorado-2010>

-- Of course you can use the usual commands to get the contents:

ls

cd Colorado-2010

-- In order to add your own file to the repository, you need to do the
following: add the file, and then check it in via "ci":

svn add Foo.m2

svn ci -m "this is where I put summary of what I've done to my file
Foo.m2"

-- To update your directory run:

svn up

-- To see the changes made to the directory:

svn stat

-- To get the summary of the changes between your file and the version
of the file someone else has checked in:

svn diff

-- Finally, if you want the latest version of everything including
packages from previous workshops:

svn co <svn://svn.macaulay2.com/Macaulay2/trunk> M2

-- Then look inside

Macaulay2/packages/development/
