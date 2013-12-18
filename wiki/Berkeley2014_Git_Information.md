---
title: Berkeley2014 Git Information
permalink: wiki/Berkeley2014_Git_Information/
layout: wiki
---

We formerly used subversion to edit our code and share with others. This
support is being phased out.

We currently use git to manage the source code of Macaulay2.

[Github](https://github.com) is a central website/location for the
hosting of git repositories (such as Macaulay2).

To get started with github, we suggest you follow the following steps
soon:

` - sign up for github at `[`https://github.com/`](https://github.com/)  
` - Email Dan Grayson your github account id and which repository you would like write access to`  
` - install git, learn how to use git, clone the repository, and continue your development efforts`  
`    with it instead of with subversion.`

With subversion, you've been accustomed to using the commands

`   svn update`  
`   svn commit`

Git is similar. Instead of "svn update" to get the changes made by
others you'll use

`   git pull`

Instead of "svn commit" to transmit your changes to the repository
you'll use

`   git commit`  
`   git push`

The command "git commit" records your changes in your local (complete)
copy of the repository, and the command "git push" transmits those
updates made to your local copy of the repository to the remote copy of
the repository at github.

There are various command line options that have to be learned to smooth
operation, but those are the basic steps.

Let us know if you have any trouble. Better yet, post questions about
the process on the google group, so everyone can benefit from the
answers.

Some potentially helpful webpages:
----------------------------------

[Pro git book](http://git-scm.com/book)

[Magit, an Emacs mode for git](https://github.com/magit/magit)

[Try git, learn git in 15
minutes!](http://try.github.io/levels/1/challenges/1)

[Learningit, a git repo on good git
practices](https://github.com/jeremyong/learningit)
