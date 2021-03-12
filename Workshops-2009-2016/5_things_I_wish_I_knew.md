---
title: 5 things I wish I knew
permalink: wiki/5_things_I_wish_I_knew/
layout: wiki
---

<b> Please find your name and write, like an answer to a FAQ, 5 things
you can't believe you did not know about M2. </b>

Hirotachi Abo
-------------

Beth Arnold
-----------

Brett Barwick
-------------

-   (Also mentioned by Franziska) Using the **sub** command to consider
    a polynomial as an element of a different ring.

<!-- -->

-   Using **coefficients** to find the leading coefficient of a
    multivariate polynomial with respect to a particular variable. (My
    first idea was to use sub to treat it as an element of
    k\[x\_1,...,x\_{n-1}\]\[x\_n\] and then use leadCoefficient.)

Example: The following code

`     R = QQ[x,y]`  
`     f = 2*x*y^3+3*y^2`  
`     (flatten coefficients(f,Variables => {y}))#1_(0,0)`

returns the leading coefficient 2\*x of f being viewed as an element of
QQ\[x\]\[y\], although this is probably not the best way of achieving
this.

-   Using **mutableIdentity** to create a mutable identity matrix of a
    given size. This is nice if you want to directly input a specific
    elementary matrix.

Charley Crissman
----------------

1.  **sub** is dangerous in that it performs unexpected coercions, e.g.
        sub((1/2)*x,x=>2)

    returns 2, not 1. I wish I had known this before, because I use sub
    all the time and now I'm afraid that many of my computations may
    have been wrong.

2.  Rings come with a special MutableHashTable called a CacheTable; if A
    is a ring, its CacheTable is stored at `A.cache`. This is where you
    should store objects that you want to attach to a ring for later
    use.
3.  General beautification tips:
    -   If you build a new class and want to hide its contents when you
        print it, the following code will do the job:
        :

            hasAttribute = value Core#"private dictionary"#"hasAttribute"
            :getAttribute = value Core#"private dictionary"#"getAttribute"
            :ReverseDictionary = value Core#"private dictionary"#"ReverseDictionary"
            :MyThing = new Type of MutableHashTable --your example class
            :globalAssignment MyThing --this does the "contents hiding" for instances with names
            :toString MyThing := net MyThing := X -> (--this part does "contents hiding" for instances without names
            :     if hasAttribute(X,ReverseDictionary) then toString getAttribute(X,ReverseDictionary)
            :     else "an example of one of my things")

          
        Now running the code:

            A = new MyThing from {}

        will yield:

            o1: A

            o1: MyThing

    -   Suppose you also want to change the `o1: MyThing` to something
        more descriptive. This will do the job:
        :

            MyThing#{Standard,AfterPrint} = X -> (
            :     << endl;                             -- double space                                                                                                                                                 
            :     << concatenate(interpreterDepth:"o") << lineNumber << " : "
            :     << "one of my favorite things from " << MyThing.Source << " to " << MyThing.Target << endl;)

Alex Diaz
---------

Bill Gary Furnish
-----------------

Luis Garcia-Puente
------------------

Courtney Gibbons
----------------

I wish I had known about the command **prune** earlier in my M2 career.
Consider a module generated as the cokernel of a random map as below:

`                           R = ZZ/101[x,y];`  
`                           S = R/ideal(x^2);`  
`                           M = coker random(S^1,S^{5:-3})`  
`                           prune M`  
`                           betti res (M, LengthLimit => 5)`  
`                           betti res (prune M, LengthLimit => 5)`

The output shows that the cokernel of the random map isn't minimally
presented by default:

`                           i3 : M = coker random(S^1,S^{5:-3})`  
`                           o3 = cokernel | -11xy2-5y3 -33xy2-19y3 32xy2-25y3 26xy2-y3 -32xy2+46y3 |`  
`                                                       1`  
`                           o3 : S-module, quotient of S`  
`                           i4 : prune M`  
`                           o4 = cokernel | y3 xy2 |`  
`                                                       1`  
`                           o4 : S-module, quotient of S`

At this workshop, I learned two very useful commands: **apply** and
**peek**. With respect to **apply**, I may never write a **for** loop
again. And with **peek**, I will always be able to figure out the keys
of a hash table!

Dan Grayson
-----------

David Eisenbud
--------------

Franziska Hinkelmann
--------------------

-   The package **RationalPoints** solves polynomial systems over finite
    fields.

<!-- -->

-   **member** is checking whether an element is in a list, **position**
    gives the position of an element in a list.

<!-- -->

-   You can easily move polynomials from one ring to another by using
    **sub**, (substitute)

<!-- -->

-   **sub** is also used to **evaluate a polynomial**. Instead of using
    a list and substituting each element, use a matrix, so it is clear
    in which ring constants are (all elements in a matrix are in the
    same ring).

R = ZZ/5\[x,y,z,w\]

F := matrix(R, \\{\\{x+y, x, 3, y+5\\}\\})

G := F

sub( G,F) -- composition of functions

sub( F, matrix \\{\\{0,1,1,0\\}\\}) -- evaluation

-   you can have several **tests** in one package. To execute tests that
    use content from a file, put the content inside the test in a
    string, write it to a temporary file, and then use this file. All
    tests are run in a temporary directory, so they cannot access files
    in the current directory.

Lars Kastner
------------

Anton Leykin
------------

-   (Types inherited from) Hashtables make much better design choice
    than List/Sequence/Matrix/etc even for data structures that seem
    simple in the beginning of the project.

<!-- -->

-   I wish I knew how to merge branches correctly with svn: here is a
    link [1](http://www.sepcot.com/blog/2007/04/SVN-Merge-Branch-Trunk).

Shaowei Lin
-----------

-   If you load a package again, the types in the package get
    "re-declared" and are technically different from the types declared
    the first time the package was loaded! The following code
    demonstrates this phenomenon. Bugs created by this technical detail
    can be hard to detect!

`i1 :   loadPackage "Graphs";`  
`i2 :   g := graph ``;`  
`i3 :   loadPackage "Graphs";`  
`i4 :   class g`  
`o4 = Graph`  
`o4 : Type`  
`i5 :   instance(g, Graph)`  
`o5 = false`  
`i6 :   g := graph ``;`  
`stdio:6:3:(3):[0]: warning: local declaration of g shields variable with same name`  
`i7 :   class g`  
`o7 = Graph`  
`o7 : Type`  
`i8 :   instance(g, Graph)`  
`o8 = true`

-   Creating a ring from a list of variables: the variables in the new
    ring are technically different from the variables in the list! In
    the example below, while "a" is recognized to be a variable of the
    ring R in i3, it is not recognized as a variable of R in i4. We need
    to re-declare the list of variables in i5 so that the right behavior
    is achieved in i6. Does anyone know a cleaner solution to this
    problem?

`i1 : varList := {a,b,c};`  
`i2 : R := QQ[varList];`  
`i3 : I := ideal(a)`  
`o3 = ideal(a)`  
`o3 : Ideal of QQ[a, b, c]`  
`i4 : J := ideal(varList#0)`  
`stdio:4:6:(3):[0]: error: no method found for applying ideal to:`  
`     argument   :  a (of class Symbol)`  
`i5 : varList = {a,b,c};`  
`i6 : J := ideal(varList#0)`  
`stdio:6:1:(3):[0]: warning: local declaration of J shields variable with same name`  
`o6 = ideal(a)`  
`o6 : Ideal of QQ[a, b, c]`

Samuel Lundqvist
----------------

Abraham Martin del Campo
------------------------

-   Manipulate matrices using "mutableMatrix"
-   Create lists using for loops: for instance

`  x = new List;`  
`  x = for i from 0 to 10 list i;`

Jason McCullough
----------------

1\. Use "any" and "all" to test if every (resp. at least one) condition
in a list holds.

2\. comodule I is a quick way of defining (module ring I)/I

3\. set gbTrace = 1,2,3 to see how your Grobner basis calculation is
going.

4\. When looking for a specific function, find a class of an input or
output and look under the "Methods that use..." or "Methods that
return..." sections of the documentation.

5\. Use "tex" and "texMath" to convert objects to tex format.

Dennis Moore
------------

When creating an ideal, if the arguments are passed as a string you can
omit the \* and ^ characters. For example, ideal("x2,xy") instead of
ideal(x^2,x\*y). When typing monomials with many variables, this becomes
very useful.

Also, going the other direction, if I is an ideal, I\_\* returns the
generators of I as a list (as opposed to gens I which returns a
matrix--although I do know how to get at the entries of a matrix now).

Sonja Petrovic
--------------

Claudiu Raicu
-------------

-   To determine the index of an IndexedVariable, one can use the
    command \`\`last":

`    last s_{3,2} yields the list {3,2}`

-   A method defined for some class can be called on descendant classes.
    So if one wants a single method to work for two classes A,B with a
    common ancestor class C, it suffices to define that method for C.

Eduardo Sáenz-de-Cabezón
------------------------

-   The use of "code" to display the actual code of a function.

Jessica Sidman
--------------

-   To format output for cutting and pasting, use "toString".

<!-- -->

-   Suppose that you are creating an ideal in a ring with many variables
    and you don't want the variables to print to the screen. For
    example, typing Grassmanian(d,n) creates and ideal in a ring with
    n+1 choose d+1 variables. If you type

I = Grassmannian(2,4),

will print only the ideal to the screen, but not the ring.

I = Grassmannian(2,4),;

will not print any output to the screen. To disable the printing of the
ring containing an ideal for an entire session of M2, type

remove (Ideal ,{Standard, AfterPrint})

Greg Smith
----------

Michael Stillman
----------------

Branden Stone
-------------

-   How to comment out a block of code: {\* comments here \*}
-   Debugging: For example, in emacs, when an error occurs you can goto
    the error message and hit return to go to the error in your code.

David Swinarski
---------------

-   Say f is a polynomial, i.e. x^2 +3 in R=QQ\[x\]. To compute f(3),
    you can use substitute.

<!-- -->

-   Say you want to call an external function, and it needs some input.
    You can use temporaryFilename to write the input file, and then use
    get to send a command and get the output, and this is perfectly
    allowable according to Dan. (I always wondered if there was a better
    way.)

<!-- -->

-   describe

<!-- -->

-   entries

Amelia Taylor
-------------

-   If you would like to find some code in the engine to model (for
    example, net HashTable), then type (code, net HashTable) into
    Macaulay2. While this displays the code in the M2 session, if you
    are using emacs and click on the line giving the path to that code
    on your computer and hit return, the full file with the code will
    open in your emacs at the line where that code lives. This makes it
    easier to cut and paste, etc.

Doug Torrance
-------------

-   scan and apply
-   the Projective=\>False option for hilbertPolynomial

Josephine Yu
------------

-   Method functions cannot take more than four parameters
-   Moving things around: sub, promote, lift, use of underscore \_ to
    specify which ring an element lives in
-   Getting pieces of a polynomial: terms, listForm, support, baseName,
    coefficient, coefficients, monomials
-   Working with lists, sets, sequences: take, drop, member
-   peek

[Return to the main CC2010
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=CC2010_-Main_Page)
