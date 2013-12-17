---
title: Packages Style Guide
permalink: wiki/Packages_Style_Guide/
layout: wiki
---

<b> Please use this page to post style (and find out and use)
conventions for writing packages in Macaulay 2.</b>

-   General recommendations :
    -   Any violation of the guide is allowed if it enhances
        readability.
    -   The rules can be violated if there are strong personal
        objections against them.

<!-- -->

-   Naming conventions :
    -   Names representing types must be nouns and written in mixed case
        starting with upper case.
    -   Variable names must be in mixed case starting with lower case.
    -   Names representing methods must be verbs and written in mixed
        case starting with lower case.
    -   The prefix "is" should be used for Boolean variables and
        methods.
    -   Abbreviations in names should be avoided.

<!-- -->

-   Order of arguments:
    -   Functions should take arguments in increasing order of
        complexity. For example, if the

`   arguments are an integer and a module, put the integer first.`

-   Solutions to puzzles:
    -   To get a user symbol, such as "x", use getSymbol "x". To get n
        user variables starting with "a", use vars(0 ..\< n).
    -   To control the order of loading of imported packages
        ("PackageImports" option) and exported packages
        ("PackageExports" option) while the current package is being
        loaded, mention the exported packages in the list of imported
        packages, and juggle the sequence of imported packages.

<!-- -->

-   Behavior of code:
    -   A package should set no variables in the User dictionary without
        an explicit request from the user.
        -   To avoid setting user variables when creating a polynomial
            ring, use something like QQ(monoid\[getSymbol "a"\]) instead
            of QQ\[getSymbol "a"\]
    -   Any names of variables in rings created by the package that get
        exposed to the user through returned values, directly or
        indirectly, should be accessible to the user. So use
        QQ(monoid\[getSymbol "a"\]) or QQ(monoid\[vars 0\]) instead of
        QQ\[a\].

<!-- -->

-   Miscellaneous :
    -   The use of magic numbers in code should be avoided.
    -   Packages should never export or protect single characters.
    -   Variables must never have dual meaning.
    -   Use of global variables should be minimized.
        -   TODO : Discuss when to overload names.
    -   The function "use" should never be used in a package.

<!-- -->

-   Layout :
    -   File content must be kept within 80 columns.
    -   The incompleteness of split lines must be made obvious: break
        after a comma, break after an operator.
-   Lazy evaluation :
    -   TODO : Discuss error checking.

<!-- -->

-   White space :
    -   Contents of regions delimited by parentheses, braces, or
        brackets that consist of multiple lines should be indented more
        than the surrounding lines, with the same indentation for every
        line.
    -   Operators should be surrounded by a space character.
        -   But "n = n+1;" doesn't look so bad, so maybe this should
            apply just to loose operators.
    -   Commas should be followed by a white space.
        -   But "QQ\[x,y,z\]" looks fine...
    -   Semicolons should be followed by a space character.
    -   Logical units within a block should be separated by one blank
        line.
    -   Statements should be aligned.

<!-- -->

-   Documentation:
    -   Each exported data type, method, and function must have a
        documentation page.
    -   Each documentation page must have an example.

<!-- -->

-   Comments :
    -   Rewrite confusing code instead of adding comments.
    -   There should be a space after a comment start sequence.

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

[Return to the Main Berkeley2014
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=Berkeley2014_-_Main_Page)
