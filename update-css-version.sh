#!/bin/sh
# Run after editing styles.css, before committing.
# Puts a fingerprint of styles.css in every page's stylesheet link, so browsers
# fetch the new file instead of using a cached one.
set -e
cd "$(dirname "$0")"
v=$(git hash-object styles.css | cut -c1-8)
for f in index.html */index.html; do
  sed "s|/styles\.css[^\"]*\"|/styles.css?v=$v\"|" "$f" > "$f.tmp"
  cat "$f.tmp" > "$f"
  rm "$f.tmp"
done
echo "styles.css version: $v"
