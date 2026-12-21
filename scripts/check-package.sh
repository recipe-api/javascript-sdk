#!/usr/bin/env bash
# Smoke-test only the files a consumer gets. No service, API key or registry.
set -euo pipefail
if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
  echo 'Expected one packed SDK tarball.' >&2
  exit 2
fi
tarball="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
cd "$scratch"
printf '{"private":true}\n' > package.json
npm install --ignore-scripts --offline --no-audit --no-fund "$tarball"
node --input-type=module <<'JS'
import assert from 'node:assert/strict';
import { RecipeApiClient, RecipeApiError } from '@recipe-api/sdk';
import { RecipeApiError as Base, TimeoutError } from '@recipe-api/sdk/errors';

assert.equal(typeof RecipeApiClient, 'function');
assert.equal(RecipeApiError, Base);
assert.ok(TimeoutError.prototype instanceof Base);
JS
