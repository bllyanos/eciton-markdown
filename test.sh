#!/bin/sh
# Runs all tests, also the examples of the CommonMark specification, which are downloaded once into `.spec`.
# TERIUM is the Tetramorium executable.
set -e
cd "$(dirname "$0")"
if [ ! -f .spec/spec.json ]; then
  mkdir -p .spec
  curl -fsS -o .spec/new https://spec.commonmark.org/0.31.2/spec.json
  mv .spec/new .spec/spec.json
fi
"${TERIUM:-terium}" test
