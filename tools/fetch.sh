#!/usr/bin/env bash
# Downloads every file in tools/files.txt into site/, checks size and SHA-256, fails on any difference.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf site work && mkdir -p site work
while read -r path size sha url inner; do
  case "$path" in ''|'#'*) continue;; esac
  case "$path" in *..*|/*) echo "bad path $path"; exit 1;; esac
  key=$(printf '%s' "$url" | sha256sum | cut -c1-16)
  [ -f "work/$key" ] || curl -fsSL --retry 3 -o "work/$key" "$url"
  mkdir -p "site/$(dirname "$path")"
  if [ -n "${inner:-}" ]; then tar -xzOf "work/$key" "$inner" > "site/$path"; else cp "work/$key" "site/$path"; fi
  got=$(sha256sum "site/$path" | cut -d' ' -f1); n=$(stat -c %s "site/$path")
  [ "$got" = "$sha" ] && [ "$n" = "$size" ] || { echo "MISMATCH $path: $n $got"; exit 1; }
  echo "ok $path $n"
done < tools/files.txt
cp README.md site/README.md
touch site/.nojekyll
