---
title: Bugs WF2012
permalink: wiki/Bugs_WF2012/
layout: wiki
---

Please update the install page and make it as streamlined as possible,
removing all distractors like fink.

[Return to the main WF2012
page](http://wiki.macaulay2.com/Macaulay2/index.php?title=WF2012_-_Main_Page)

-   pdim may not give the right answer when the input is not pruned:

` R = QQ[t];`  
` M = image map(R^1,R^2,matrix{ {1,t} });`  
` pdim M -- yields value 1`  
` pdim(prune M) -- yields value 0 (which is the correct one)`

-Claudiu
