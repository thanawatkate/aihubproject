#!/usr/bin/env bash
# Local CI: same checks as .github/workflows/ci.yml.
# Usage: bash scripts/ci-local.sh   (or: npm run ci:local)
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

step() { printf '\n==> %s\n' "$1"; }

# Reinstall only when the lockfile is newer than what is installed.
if [[ ! node_modules/.package-lock.json -nt package-lock.json ]]; then
  step "Install dependencies"
  npm ci
fi

step "Typecheck"
npm run typecheck

step "Tests"
npm test

step "Build"
npm run build

printf '\nLocal CI passed.\n'
