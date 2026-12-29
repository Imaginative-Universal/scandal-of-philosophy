#!/bin/sh
# Files Fable's texts of one turn from /tmp/writing. take_claude.sh TURN [--final]
for a in "X neg" "Y aff"; do set -- $1 $2 $a; t=$1; if [ "$2" = "--final" ]; then f=--final; r=$3; s=$4; else f=; r=$2; s=$3; fi
  for i in $(seq 15); do
    [ -f out/$r/$s-$t/O$i.md ] || python3 file_text.py $r $s $t O$i /tmp/writing/$r-$t-filed/O$i.md $f 2>&1
  done
  if [ -n "$f" ]; then set -- $t --final; else set -- $t; fi
done
