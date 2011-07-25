---
title: SVN information
permalink: wiki/SVN_information/
layout: wiki
---

We use subversion to edit our code and share with others.

Extensive SVN documentation: <http://svnbook.red-bean.com/>

To check if you are online properly: **svn ls
<svn://svn.macaulay2.com/Macaulay2>**

To check out stuff from the repository: **svn co
<svn://svn.macaulay2.com/Macaulay2/workshops/IMA-2011>** This command
will download the contents of the IMA-2011 folder, including all the
packages we are working on right now.

If you'd like to add a file that has never been checked in before, run:
*' svn add filename*' .

To check a file in, run: '''svn ci -m 'adding some text to README' '''.

To update your repository: '''svn up '''; run this command from the
folder IMA-2011, for example.

To see summary of changes that other people have made: **svn log** .

To get version control commands inside emacs: **C-x v C-h**

[Return to the Main IMA2011
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=IMA2011_-_Main_Page)
