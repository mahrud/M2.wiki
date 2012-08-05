---
title: Spectral Sequences
permalink: wiki/Spectral_Sequences/
layout: wiki
---

General Goal
------------

Implement the data types and methods for creating and manipulating the
spectral sequences arising from a filtered chain complex.

Specific Goals
--------------

Implement the following data types:

1.  FilteredComplex
2.  SpectralSequence
3.  SpectralSequenceSheet

Implement the following methods:

1.  FilteredComplex ^ ZZ := ChainComplex
2.  filteredComplex List := FilteredComplex (given a list of chain
    complex maps)
3.  spectralSequence FilteredComplex := SpectralSequence
4.  SpectralSequence \_ ZZ := SpectralSequenceSheet
5.  SpectralSequence \_ \* := SpectralSequenceSheet
6.  SpectralSequenceSheet . dd := ChainComplexMap
7.  chainComplex(SpectralSequenceSheet, List) := ChainComplex
8.  support SpectralSequenceSheet := something like BettiTally ? (which
    modules are nonzero)
9.  minimalPresentation SpectralSequenceSheet := SpectralSequenceSheet
10. cohomology SpectralSequenceSheet := SpectralSequenceSheet

Comments:

1.  want both cohomological and homological spectral sequences
2.  can we get the associated long exact sequences in special cases

Examples:

1.  tensor complexes
2.  Hom complexes
3.  simplicial complex filtered by its skeleton
4.  Serre spectral sequence for the Hopf filtration
5.  
