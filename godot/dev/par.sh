#!/usr/bin/env bash
# Runs Godot once per input line, J at once (default: the number of cores), as CI's smoke tests and click hunts do:
#   printf '%s\n' "-- --smoke --tab=market" "-- --hunt=150 --seed=1" | GODOT=godot godot/dev/par.sh "SMOKE OK" 300
# Each line is the Godot arguments after --path godot; those after "--" are split at each space before "--" (so --do=bes:Throne Guard is one). A run passes when
# its output has MARKER and no SCRIPT ERROR (and none of the extra BAD patterns, a grep -e list, if given as $3).
# Each run gets its own user:// folder (XDG_DATA_HOME), so runs that write the save or settings don't meet.
# Prints one line per run, the whole output of each failed one, and exits 1 if any failed.
set -u
MARKER=$1 LIMIT=$2 BAD=${3:-SCRIPT ERROR}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
GODOT=${GODOT:-godot}
export MARKER LIMIT BAD ROOT GODOT
one() {
	local dir; dir=$(mktemp -d)
	local engine=${1%%-- *}   # what stands before the "--" is for the engine: one argument a word
	local -a args; read -ra args <<< "$engine"
	local -a own; mapfile -t own < <(sed 's/ --/\n--/g' <<< "${1#"$engine"}"); args+=("${own[@]}")
	local t0=$SECONDS
	XDG_DATA_HOME=$dir timeout "$LIMIT" "$GODOT" --headless --path "$ROOT" "${args[@]}" > "$dir/out.log" 2>&1
	if grep -q "$MARKER" "$dir/out.log" && ! grep -q -e "SCRIPT ERROR" -e "$BAD" "$dir/out.log"; then
		echo "ok   $1 ($((SECONDS - t0)) s)"; rm -rf "$dir"
	else
		echo "FAIL $1"; cat "$dir/out.log"; rm -rf "$dir"; return 1
	fi
}
export -f one
xargs -d '\n' -P "${J:-$(nproc)}" -I{} bash -c 'one "$1"' _ {} || { echo "some runs failed"; exit 1; }
