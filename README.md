# malloc_trim.sh

Tool to force a process to return free memory to the kernel


## Table of contents

<!-- mdtoc-start -->
&bull; [malloc_trim.sh](#malloc_trimsh)  
&nbsp;&nbsp;&nbsp;&nbsp;&bull; [Table of contents](#table-of-contents)  
&nbsp;&nbsp;&nbsp;&nbsp;&bull; [Introduction](#introduction)  
&nbsp;&nbsp;&nbsp;&nbsp;&bull; [Warnings](#warnings)  
&nbsp;&nbsp;&nbsp;&nbsp;&bull; [License](#license)  
<!-- TOC created by '../mdtoc/mdtoc.pl README.md' (see https://github.com/fordsfords/mdtoc) -->
<!-- mdtoc-end -->


## Introduction

If you have a process that allocated a lot of memory and then frees it,
you may be disappointed to see that the process continues holding its
peak amount of physical memory (RSS).

This tool runs gdb on the process, which temporarily suspends execution,
calls "malloc_trim()", and resumes the process. This should return
much of the freed memory to the kernel.

You shouldn't need to use this.
The kernel takes care of memory for you. 
Why do you care if a proces holds memory it doesn't need?
If the system runs low on memory, the kerenl will reap memory
from the process.

But the kernel might not do it in the optimal way.
Sometimes you want more control over how system memory is managed.
This gives you some control over it.

## Warnings

If you use this:

* You'll probably need to be root to run this. Or sudo.

* This is a somewhat disruptive operation. It halts execution of the process
  for a second or two, maybe longer. But the overall system state should
  survive, including open sockets. However, for programs that receive
  high-speed UDP data, some loss of incoming packets can happen.

* If/when the program needs to malloc more memory, the program will have to
  go to the kernel to satisfy the allocations. This will somewhat slow down
  subsequent execution.

* The tool might complain about not finding a ".c" file. For example:
```
$ sleep 1000 &
[1] 460
$ sudo ./malloc_trim.sh 460
...
78      ../sysdeps/unix/sysv/linux/clock_nanosleep.c: No such file or directory.
$1 = 0
...
```
GDB wants to print the source code line of the program where it was halted,
and your system doesn't have source files for all of Linux.
But we don't care about that. The fact that it printed "$1 = 0" means that the
call to `malloc_trim()` happened. In this case, it was not able to return
any memory to the kernel (the sleep command doesn't need to malloc and free).

## License

I want there to be NO barriers to using this code, so I am releasing it to the public domain.  But "public domain" does not have an internationally agreed upon definition, so I use CC0:

This work is dedicated to the public domain under CC0 1.0 Universal:
http://creativecommons.org/publicdomain/zero/1.0/

To the extent possible under law, Steven Ford has waived all copyright
and related or neighboring rights to this work. In other words, you can 
use this code for any purpose without any restrictions.
This work is published from: United States.
Project home: https://github.com/fordsfords/malloc_trim
