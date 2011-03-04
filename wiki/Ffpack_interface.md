---
title: Ffpack interface
permalink: wiki/Ffpack_interface/
layout: wiki
---

Types to potentially include in M2, or at least at the engine level:
--------------------------------------------------------------------

` typedef Modular`<double>` Field -- field type, but need to give characteristic to object`  
` `  
` matrix is just an array of Field::Element's (i.e. Field::Element*), stored row-wise`

Functions to interface to:
--------------------------

FFPACK::Rank(Field, rowdim, coldim, matrix A, leading dim of A)

FFPACK::NullSpaceBasis(Field, FFLAS::FflasRight (maybe left too),
\#rows, \#cols, matrix A, leading dim, return value(pointer to
Field::Element's), return:(leading dim of nullspace?), return val: dim
of nullspace)

FFPACK::Invert2(Field, \#rows, matrix, leading dim, pre-allocated
storage, ..., nullspacedim\_returnval)

also include: LU decomposition, row reduction, solving, det,
multiplication
