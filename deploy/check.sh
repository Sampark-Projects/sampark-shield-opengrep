#!/bin/sh
# Checks the Sampark Shield image.   sh deploy/check.sh [image]
image=${1:-sampark-shield:2.2.0}; bad=0
dir=$(mktemp -d); trap 'rm -rf "$dir"' EXIT; chmod 755 "$dir"
result() { if [ "$2" = "$3" ]; then echo "ok    $1"; else echo "FAIL  $1 (expected $2, got $3)"; bad=1; fi; }
rules=$(cd "$(dirname "$0")/rules" && pwd)
result "version" 2.2.0 "$(docker run --rm "$image" --version 2>/dev/null)"
echo 'x = 1' > "$dir/a.py"; docker run --rm -v "$dir:/src:ro" -v "$rules:/rules:ro" "$image" scan --config /rules/example.yaml --error . >/dev/null 2>&1; result "clean code passes" 0 $?
printf 'import os, hashlib\nos.system(input())\nhashlib.md5(b"x")\n' > "$dir/a.py"; echo 'eval(x)' > "$dir/b.js"
docker run --rm -v "$dir:/src:ro" -v "$rules:/rules:ro" "$image" scan --config /rules/example.yaml --error . >/dev/null 2>&1; result "unsafe code fails the pipeline" 1 $?
result "finds all 3 planted problems" 3 "$(docker run --rm -v "$dir:/src:ro" -v "$rules:/rules:ro" "$image" scan --config /rules/example.yaml --json . 2>/dev/null | grep -o '"check_id"' | wc -l | tr -d ' ')"
[ $bad = 0 ] && echo "All checks passed." || echo "Something failed."
exit $bad
