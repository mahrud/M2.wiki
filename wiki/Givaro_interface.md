---
title: Givaro interface
permalink: wiki/Givaro_interface/
layout: wiki
---

Givaro GFqDom\<\> example:

`GFqDom`<long>`::Residu_t prime,exponent;`  
  
`std::vector<GFqDom`<long>`::Residu_t> irreducible_11_2;`  
`irreducible_11_2.resize(3,1);`  
`irreducible_11_2[0]=6; // 6`  
`irreducible_11_2[1]=9; // + 9*11`  
`irreducible_11_2[2]=1; // + 11^2`  
  
`GFqDom`<long>` gfqField( 11, 2, irreducible_11_2);`

**get Characteristic:**

`  gfqField.characteristic();`

**get Cardinality :**

`gfqField.cardinality();`

**get Generator:**

------------------------------------------------------------------------

wrong way (does not work as expected) :

`GFqDom`<long>`::Element   gen = gfqField.generator();`

correct way:

`GFqDom`<long>`::Element  gen;`  
`gfqField.generator(gen);`

'''get mod polynomial representation '''

`gfqField.irreducible()`

the mod polynomial is coded in a 'long int' (depends on GfqDom template
parameter) : if the polynomial is = 'a + b\*x + c\*x^2 ' then the
representation is a + b\*char + c\*char^2 + ....

**construct a field element**

`el = GFqDom`<long>`::Element(generatorExponent);`

i did'nt figure out, what GFqDom<long>::init(elOut,input) exactly does ,
but it does not work as one would expect.

It seems that in this field object (GFqDom<long>) elements are
represented via the generator exponent.  
And the convert()-Function converts the element (generator exponent)
back to a polynomial representation: if the polynomial is
'a+b\*x+c\*x^2+...' then the polynomial representation is a + b\*char +
c\*char^2 +...)
