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

Using the Debuger
-----------------
