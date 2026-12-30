#!/usr/bin/env bash
# The catalog is built from flows/<slug>.flow.toml and nothing else. A file
# in a subfolder, with another ending, or outside flows/ would be left out
# without a word, so it fails here instead.
# Usage: tools/check-files.sh
set -euo pipefail

failed=0
while IFS= read -r -d '' path; do
  if [[ "$path" =~ ^flows/[a-z0-9-]+\.flow\.toml$ ]]; then continue; fi
  if [[ "$path" == flows/* || "${path,,}" == *.flow.toml ]]; then
    printf '::error::%q is not where the catalog looks. A flow goes in flows/<slug>.flow.toml, where the slug is lowercase letters, digits and hyphens.\n' "$path"
    failed=1
  fi
done < <(git ls-files -z)
exit "$failed"
