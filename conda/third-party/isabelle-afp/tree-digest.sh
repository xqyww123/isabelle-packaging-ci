#!/bin/bash
# The AFP tree digest that recipe.yaml pins (tree_sha256): the sha256 of the sha256sum
# listing of everything under etc/, thys/ and tools/ of an AFP directory, sorted by path
# in the C locale.
#   tree-digest.sh DIR      prints the digest
#   tree-digest.sh -l DIR   prints the listing
set -euo pipefail
listing() { cd "$1" && find etc thys tools ! -type d -print0 | LC_ALL=C sort -z | xargs -0 sha256sum; }
if [ "$1" = -l ]; then
  listing "$2"
else
  listing "$1" | sha256sum | cut -d' ' -f1
fi
