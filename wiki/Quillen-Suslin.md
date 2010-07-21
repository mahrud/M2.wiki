---
title: Quillen-Suslin
permalink: wiki/Quillen-Suslin/
layout: wiki
---

The Quillen-Suslin Theorem states that any projective module $$M$$ over
a polynomial ring <math>$k\[x\_1,\\ldots,x\_n\]$\<\\math\> is free.
Given a presentation of a projective module <math>$M$\<\\math\> by
generators and relations, one would like to be able to compute a free
generating set for <math>$M$\<\\math\>. Our goal is to implement such an
algorithm into a new package for Macaulay2.

Recommended reading:

\- Logar, Alessandro; Sturmfels, Bernd, Algorithms for the
Quillen-Suslin theorem. J. Algebra 145 (1992), no. 1, 231--239.

\- Laubenbacher, Reinhard C.; Woodburn, Cynthia J. A new algorithm for
the Quillen-Suslin theorem. Beiträge Algebra Geom. 41 (2000), no. 1,
23--31.

An algorithm to compute such a generating set for a projective module
has already been implemented in Maple, and the documentation for the
Maple package can be found at:

[QuillenSuslin Maple Package
Documentation](http://wwwb.math.rwth-aachen.de/QuillenSuslin/)

The author of this package also has some notes about the relevant
algorithms, which can be found on pages 25-43 of the following PhD
thesis:

[<http://wwwb.math.rwth-aachen.de/~fabianska/PSLHomepage/DissertationAF.pdf>](http://wwwb.math.rwth-aachen.de/~fabianska/PSLHomepage/DissertationAF.pdf)
