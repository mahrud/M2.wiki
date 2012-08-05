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
2.  spots FilteredComplex := List (list of consecutive integers)
3.  SpectralSequence \_ ZZ := SpectralSeqeuncePage
4.  SpectralSequence \_ \* := SpectralSequencePage
5.  minimalPresentation SpectralSequencePage := SpectralSequencePage
6.  cohomology SpectralSequencePage := SpectralSequencePage
