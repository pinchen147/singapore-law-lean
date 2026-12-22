#!/bin/bash
# Checks the structure of every Act: that each cross-reference points at a provision that exists,
# except those listed as missing, which are proved to be missing.
#   scripts/check_acts.sh           about two minutes, at most 4 Lean processes
#   scripts/check_acts.sh --replay  also runs every proof through the kernel a second time (slower)
# Set LEAN_BIN to a folder holding `lean` if it is not on PATH. With SG_LAW set to the law text, it also
# rebuilds the Lean files from that text and confirms they are the same.
here="$(cd "$(dirname "$0")" && pwd)"; acts="${ACTS_DIR:-$here/../acts}"
[ -n "$LEAN_BIN" ] && export PATH="$LEAN_BIN:$PATH"
command -v lean >/dev/null || { echo "lean not found; set LEAN_BIN"; exit 2; }
jobs=${JOBS:-4}; [ "$jobs" -gt 4 ] && jobs=4
export OUT; OUT=$(mktemp -d); trap 'rm -rf "$OUT"' EXIT
export LEAN_PATH="$OUT"; mkdir -p "$OUT/Tables"; cd "$acts" || exit 2
start=$SECONDS; fail=0
stop() { echo "FAIL: $1"; exit 1; }

# No shortcuts: nothing that could make Lean accept an unproved statement
if perl -0ne 's{/-.*?-/}{}gs; s{--[^\n]*}{}g; print "$ARGV: $1\n" while /\b(sorry|admit|native_decide|axiom|unsafe|implemented_by|extern|opaque|skipKernelTC|addDecl\w*|ofReduceBool|csimp)\b/g' Law.lean All.lean Tables/*.lean [A-Z]*.lean | sort -u | grep .; then stop "shortcut found"; fi

one() { # compile one file; anything Lean prints beyond the axiom report is a failure
  f="$1"; m="${f%.lean}"
  if ! lean -DwarningAsError=true -o "$OUT/$m.olean" "$f" >"$OUT/$m.log" 2>&1; then echo "$f" >>"$OUT/failed"; fi
}
export -f one
one Law.lean
[ -s "$OUT/failed" ] && { cat "$OUT/Law.log"; stop "Law.lean"; }
ls Tables/*.lean | xargs -P "$jobs" -I{} bash -c 'one {}'
ls [A-Z]*.lean | grep -vxE 'Law.lean|All.lean' | xargs -P "$jobs" -I{} bash -c 'one {}'
if [ ! -s "$OUT/failed" ]; then one All.lean; fi
if [ -s "$OUT/failed" ]; then
  sort "$OUT/failed" | head -20 | while read -r f; do echo "FAIL $f"; head -8 "$OUT/${f%.lean}.log"; done
  stop "$(wc -l <"$OUT/failed" | tr -d ' ') files rejected by Lean"
fi

# Every theorem rests on nothing beyond Lean's three standard axioms, and every Act reports
n=$(ls Tables/*.lean | wc -l | tr -d ' ')
extra=$(cat "$OUT"/*.log | tr '\n' ' ' | grep -oE 'depends on axioms: \[[^]]*\]' | sed 's/.*\[//; s/\]//' | tr ',' '\n' | tr -d ' ' | grep -v '^$' | grep -vxE 'propext|Classical\.choice|Quot\.sound' | sort -u)
[ -n "$extra" ] && stop "extra axioms: $extra"
got=$(grep -lE "'Law\.[A-Za-z0-9]+\.counted' (depends|does not depend)" "$OUT"/*.log | wc -l | tr -d ' ')
[ "$got" = "$n" ] || stop "$got of $n Acts reported"
grep -q "'Law.totals'" "$OUT/All.log" || stop "no totals"
for f in Tables/*.lean; do grep -qx "import $(basename "$f" .lean)" All.lean || stop "$f is not in All.lean"; done

if [ "$1" = --replay ]; then
  command -v leanchecker >/dev/null || stop "leanchecker not found"
  { echo Law; ls Tables/*.lean | sed 's/.lean$//; s|/|.|'; ls [A-Z]*.lean | sed 's/.lean$//' | grep -vx Law; } | xargs -P "$jobs" -n 40 leanchecker || stop "kernel replay"
  echo "Kernel replay: ok"
fi
if [ -n "$SG_LAW" ]; then PYTHONDONTWRITEBYTECODE=1 python3 "$here/generate.py" --check || fail=1; else echo "Set SG_LAW to compare with the law text (skipped)"; fi

t=$(tr '\n' ' ' <All.lean | grep -oE '= ⟨[0-9, ]+⟩ := by' | grep -oE '[0-9]+' | tr '\n' ' '); set -- $t
total=$(($2 + $4 + $5))
echo "Lean accepted $n Acts with $1 provisions and $total cross-references:"
awk -v a="$(($2 - $3))" -v m="$3" -v o="$4" -v u="$5" -v t="$total" 'BEGIN{
  printf "  %7d  %6.2f%%  point at a provision that exists\n", a, 100*a/t
  printf "  %7d  %6.2f%%  point at a provision proved absent from the text (each has a remark)\n", m, 100*m/t
  printf "  %7d  %6.2f%%  point outside the tables, with a reason\n", o, 100*o/t
  printf "  %7d  %6.2f%%  not settled by the printed words, with a reason\n", u, 100*u/t }'
echo "$((SECONDS - start)) seconds"
exit $fail
