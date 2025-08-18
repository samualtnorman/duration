#!/bin/sh
set -ex
rm dist --recursive --force
mkdir dist --parents
./rollup.config.js --configJsr
scripts/emit-dts.sh
scripts/prepend-readme.js readme.md dist/default.d.ts
scripts/emit-jsr-json.js
