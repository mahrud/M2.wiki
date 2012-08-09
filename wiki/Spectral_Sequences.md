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

Implemented the following data types:

1.  FilteredComplex
2.  SpectralSequence
3.  SpectralSequenceSheet

Implemented the following methods:

1.  truncate(ZZ, ChainComplex) := ChainComplex
2.  Hom(ChainComplex, ChainComplex) := ChainComplex
3.  FilteredComplex ^ ZZ := ChainComplex
4.  filteredComplex List := FilteredComplex (given a list of chain
    complex maps)
5.  filteredComplex ChainComplex := FilteredComplex (needs an option to
    cover various cases?)
6.  Hom(FilteredComplex, ChainComplex) := FilteredComplex
7.  Hom(ChainComplex, FilteredComplex) := FilteredComplex
8.  FilteredComplex \*\* ChainComplex := FilteredComplex
9.  ChainComplex \*\* FilteredComplex := FilteredComplex
10. spectralSequence FilteredComplex := SpectralSequence
11. SpectralSequence \_ ZZ := SpectralSequenceSheet
12. SpectralSequence \_ \* := SpectralSequenceSheet
13. SpectralSequenceSheet . dd := ChainComplexMap
14. support SpectralSequenceSheet := something like BettiTally ? (which
    modules are nonzero)
15. minimalPresentation SpectralSequenceSheet := SpectralSequenceSheet

Required changes:

1.  implement chainComplex(SpectralSequenceSheet, List) := ChainComplex
2.  need to make the output/net look better
3.  want both cohomological and homological spectral sequences
4.  convert SpectralSequenceSheets into a type of ChainComplex
5.  can we get the associated long exact sequences in special cases
6.  need an isWellDefined command that checks to make sure the
    ChainComplexMaps are well-defined. (we care where the differential
    comes from)
7.  when Hom(Matrix, Module) is implemented for free modules --- debug
8.  need to add tests

Examples:

1.  change of ring spectral sequences for Tor and (Ext - can we without
    injectives?)
2.  spectral sequence relating local and global Ext
3.  simplicial complex filtered by its skeleton
4.  Serre spectral sequence for the Hopf filtration

[Return to the main WF2012
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=WF2012_-_Main_Page)
