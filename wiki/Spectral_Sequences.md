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
3.  filteredHom ChainComplex ChainComplex := FilteredComplex
4.  filteredTensor ChainComplex ChainComplex := FilteredComplex
5.  spectralSequence FilteredComplex := SpectralSequence
6.  SpectralSequence \_ ZZ := SpectralSequenceSheet
7.  SpectralSequence \_ \* := SpectralSequenceSheet
8.  SpectralSequenceSheet . dd := ChainComplexMap
9.  chainComplex(SpectralSequenceSheet, List) := ChainComplex
10. support SpectralSequenceSheet := something like BettiTally ? (which
    modules are nonzero)
11. minimalPresentation SpectralSequenceSheet := SpectralSequenceSheet
12. cohomology SpectralSequenceSheet := SpectralSequenceSheet

Comments:

1.  want both cohomological and homological spectral sequences
2.  can we get the associated long exact sequences in special cases

Examples:

1.  change of ring spectral sequences for Tor and Ext
2.  spectral sequence relating local and global Ext
3.  simplicial complex filtered by its skeleton
4.  Serre spectral sequence for the Hopf filtration
