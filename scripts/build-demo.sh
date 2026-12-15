#!/usr/bin/env bash
# Regenerate the report published on GitHub Pages at /report.html.
# docs/index.html is the hand-written interactive demo — never overwrite it.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p docs
go run . analyze examples/incident.log -o html > docs/report.html
echo "wrote docs/report.html"
