#!/bin/sh
# Run from formal/. Fails if a proof file is missing from lakefile.toml, since Lean
# would then never check it, or if a file uses sorry, an added axiom, or native_decide.
status=0
for f in $(find . -name '*.lean' -not -path './.lake/*' | sort); do
  path=${f#./}
  module=$(printf '%s' "$path" | sed 's/\.lean$//; s/\//./g')
  if ! grep -q "\"$module\"" lakefile.toml; then
    echo "::error file=formal/$path::$module is not listed in formal/lakefile.toml, so it would not be checked."
    status=1
  fi
  if grep -nE '(^|[^[:alnum:]_])sorry([^[:alnum:]_]|$)|^[[:space:]]*axiom[[:space:]]|native_decide' "$f"; then
    echo "::error file=formal/$path::uses sorry, an added axiom, or native_decide."
    status=1
  fi
done
exit $status
