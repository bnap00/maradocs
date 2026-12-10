#!/usr/bin/env bash
# Stage one workspace package on npm (CI, via OIDC trusted publishing).
# Usage: scripts/stage-publish.sh <package-dir>
set -euo pipefail

dir="$1"
name=$(node -p "require('./$dir/package.json').name")
version=$(node -p "require('./$dir/package.json').version")

if npm view "$name@$version" version >/dev/null 2>&1; then
  echo "$name@$version is already published; skipping."
  exit 0
fi

out=$(mktemp -d)
pnpm --filter "./$dir" pack --pack-destination "$out"
npm stage publish "$out"/*.tgz --provenance --access public
