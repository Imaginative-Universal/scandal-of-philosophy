#!/bin/sh
# Puts Fable's tasks for one turn into /tmp/writing. prep_claude.sh TURN
for a in "X neg" "Y aff"; do set -- $1 $a; python3 build.py turn $2 $3 $1
  mkdir -p /tmp/writing/$2-$1 /tmp/writing/$2-$1-filed
  for i in $(seq 15); do cp prompts/turn/$2-$3-$1-O$i.md /tmp/writing/$2-$1/O$i.md; done; done
