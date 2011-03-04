---
title: Ffpack interface
permalink: wiki/Ffpack_interface/
layout: wiki
---

Types to potentially include in M2, or at least at the engine level:
--------------------------------------------------------------------

` typedef Modular`<double>` Field -- field type, but need to give characteristic to object`  
` `

Functions to interface to:
--------------------------

` FFPack::Rank(Field, rowdim, coldim, matrix A, leading dim of A)`

` matrix is just an array of Field::Element's`
