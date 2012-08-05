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
3.  SpectralSequencePage ?

Implement the following methods:

1.  FilteredComplex ^ ZZ := ChainComplex
2.  filteredComplex List := FilteredComplex (given a list of chain
    complex maps)
3.  spots FilteredComplex := List (list of consecutive integers)
4.  spectralSequence FilteredComplex := SpectralSequence
5.  SpectralSequence \_ ZZ := SpectralSequencePage
6.  SpectralSequence \_ \* := SpectralSequencePage
7.  support SpectralSequencePage := BettiTable ? (which modules or
    nonzero)
8.  minimalPresentation SpectralSequencePage := SpectralSequencePage
9.  cohomology SpectralSequencePage := SpectralSequencePage

Comments:

1.  want both cohomological and homological spectral sequences
2.  can we get the associated long exact sequences in special cases

Examples:

1.  tensors complexes
2.  Hom complexes
3.  simplicial complex filtered by its skeleton
4.  Serre spectral sequence for the Hopf filtration
5.  
