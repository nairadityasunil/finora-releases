#!/bin/sh
# Fails if a file that holds secrets, or text that looks like one, is about to be published.
# With no argument it looks at every tracked file; with a commit range, at what those commits add.
set -eu

names='(^|/)(\.env(\.[^/]*)?|secrets\.env|issuer\.json)$|\.(pem|pfx|p12|finlic)$'
keys='xkeysib-[a-f0-9]{30}|github_pat_[A-Za-z0-9_]{30}|ghp_[A-Za-z0-9]{30}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----'

if [ "$#" -eq 0 ]; then
  files=$(git ls-files)
  found=$(git grep --cached -lIE -e "$keys" || true)
else
  files=$(git log --diff-filter=AMR --name-only --pretty=format: "$@")
  found=$(git log -p --no-color --pretty=format: "$@" | grep -E '^\+' | grep -cE -e "$keys" || true)
  [ "$found" = "0" ] && found=''
fi

bad=$(printf '%s\n' "$files" | grep -E "$names" | grep -vE '\.env\.example$' || true)

if [ -n "$bad" ]; then
  echo "Refused: these files hold settings or keys and must not be published:" >&2
  printf '%s\n' "$bad" >&2
  exit 1
fi
if [ -n "$found" ]; then
  echo "Refused: something that looks like a secret key is being published: $found" >&2
  exit 1
fi
