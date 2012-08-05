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
4.  SpectralSequence \_ ZZ := SpectralSeqeuncePage
5.  SpectralSequence \_ \* := SpectralSequencePage
6.  minimalPresentation SpectralSequencePage := SpectralSequencePage
7.  cohomology SpectralSequencePage := SpectralSequencePage
