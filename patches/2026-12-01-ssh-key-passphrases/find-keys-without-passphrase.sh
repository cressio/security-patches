#!/bin/sh
# Lists SSH private key files in ~/.ssh that open without a passphrase.
# Read-only: it prints file names only, never key contents, and changes nothing.
# No guarantees. See the repo LICENSE.
dir="${1:-$HOME/.ssh}"
found=0
for f in "$dir"/*; do
  [ -f "$f" ] || continue
  head -c 64 "$f" 2>/dev/null | grep -q 'PRIVATE KEY' || continue
  if ssh-keygen -y -P '' -f "$f" >/dev/null 2>&1; then
    echo "NO PASSPHRASE: $f"
    found=$((found + 1))
  fi
done
echo "$found key file(s) without a passphrase in $dir"
