#!/bin/bash
# Shared by ci.yaml and release.yaml so PR CI accepts exactly what the release accepts.
v=$(cat "$(dirname "$0")/../VERSION")
# Release must be all digits (check-upstream bumps it); Docker tags allow 128 chars.
if ! [[ $v =~ ^[0-9]+(\.[0-9]+)*-[0-9]+$ && ${#v} -le 128 ]]; then
  echo "VERSION '$v' must look like <upstream>-<release>, e.g. 1.12.1-3, at most 128 chars" >&2
  exit 1
fi
