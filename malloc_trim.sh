#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <pid>"
  exit 1
fi

PID=$1

gdb -q -batch -ex "attach $PID" -ex "call (int)malloc_trim(0)" -ex "detach" -ex "quit"
