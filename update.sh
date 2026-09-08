#!/usr/bin/env sh
# Point the formula at a release: version, URLs and checksums.  sh update.sh v0.3.0
set -e
TAG=${1:?usage: update.sh vX.Y.Z}
VER=${TAG#v}
cd "$(dirname "$0")"
F=Formula/geoparquet-validator.rb
BASE="https://github.com/geoparquet/geoparquet-validator/releases/download/$TAG/geoparquet-validator-$TAG"
sed -i.bak -E "s/version \"[^\"]+\"/version \"$VER\"/; s#/download/v[0-9.]+/geoparquet-validator-v[0-9.]+-#/download/$TAG/geoparquet-validator-$TAG-#g" "$F"
for t in aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-gnu x86_64-unknown-linux-gnu; do
  S=$(curl -sL "$BASE-$t.tar.gz" | shasum -a 256 | cut -d' ' -f1)
  awk -v t="$t" -v s="$S" '{ if (found && $1=="sha256") { sub(/"[0-9a-f]+"/, "\"" s "\""); found=0 } if ($0 ~ t) found=1; print }' "$F" > "$F.tmp" && mv "$F.tmp" "$F"
done
rm -f "$F.bak"
echo "formula now at $TAG"
