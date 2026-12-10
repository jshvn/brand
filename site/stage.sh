#!/bin/sh
# Stages what Pages serves at brand.ijosh.com into public/. Pure copies: the Pages
# build image runs this with nothing installed.
set -eu
out="${1:-public}"
rm -rf "$out"
mkdir -p "$out"
cp site/index.html site/404.html site/_headers site/robots.txt "$out/"
cp tokens.css "$out/"
cp -R mark "$out/mark"
cp -R social "$out/social"
cp -R share "$out/share"
cp -R photo "$out/photo"
cp -R fonts "$out/fonts"
cp -R terminal "$out/terminal"
echo "staged $(find "$out" -type f | wc -l | tr -d ' ') files into $out/"
