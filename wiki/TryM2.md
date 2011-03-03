---
title: TryM2
permalink: wiki/TryM2/
layout: wiki
---

Server side:

-   ~~Use threading to allow access by multiple users at the same
    time.~~ \_DONE\_
-   ~~Make Ruby able to kill a M2 that gets stuck.~~ \_DONE\_
-   Make interrupt command available.
-   Filter commands given for unwanted commands (e.g. 'run') to enhance
    security.
-   Limit number of users.
-   Restrict memory for each user. There is a resource limit option that
    can be set for each M2 that is opened. See the manual for Ruby
    spawn.
-   ~~Solve buffered pipes problem, the output of M2 is not passed on to
    Ruby immediately. This can be solved using PTY.spawn(...) instead of
    Open3.popen3.~~ There is still linebuffering turned on.
