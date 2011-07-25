---
title: SVN information
permalink: wiki/SVN_information/
layout: wiki
---

We use subversion to edit our code and share with others.

Extensive SVN documentation: <http://svnbook.red-bean.com/>

To check if you are online properly: svn ls
<svn://svn.macaulay2.com/Macaulay2>

To check out stuff from the repository: svn co
<svn://svn.macaulay2.com/Macaulay2/workshops/IMA-2011> This command will
download the contents of the IMA-2011 folder, including all the packages
we are working on right now.

To check a file in, run: svn ci -m 'adding some text to README'.

To update your repository: svn up.

To see summary of changes that other people have made: svn log.
