---
title: Packages Style Guide
permalink: wiki/Packages_Style_Guide/
layout: wiki
---

<b> Please use this page to post style (and find out and use)
conventions for writing packages in Macaulay 2.</b>

-   Types are capitalized (e.g., Ring, Module).
-   Functions are uncapitalized (lower case) (e.g., dim, length).
-   Packages should never export a variable whose name is a single
    letter (e.g., 'x').
-   Lazy evaluation
-   White space: indentations with functions and loops; blank spaces as
    in english

Questions
---------

I have the feeling that things exported from packages should have
descriptive names, whether those happen to be short or long, and if
something has a long name, the package should simply export it, without
trying to also export an abbreviation. For example, if a package has a
method called "multiplierIdealDeterminantal", a reasonable abbreviation
would be "mid", but exporting seems pretty irresponsible, as many people
might want to use the name "mid" for something else. I think it might be
better style for the package to just export the long name and leave it
up to users to choose what abbreviation they want. (After all, some
users might not care about that method, and are using other things in
the package, so there's no point for them having an abbreviation, it
just uses up namespace; other users might intend to use
"multiplierIdealDeterminantal" and they can choose to give it an
abbreviation.) Is this a reasonable thing to think? (Am I making a big
deal out of a minor issue?) - Zach.

[Return to the main WF2012
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=WF2012_-_Main_Page)
