#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
npm ci --no-fund
npm run typecheck
npm run build
git diff --exit-code -- dist/
npm test
npm audit --omit=dev
