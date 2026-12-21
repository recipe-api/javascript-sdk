# Recipe API JavaScript SDK

This public repository is a GitHub installation source for the TypeScript
and JavaScript client. Support Node 18 and later without runtime dependencies.
The API, credentials, migrations and hosted service belong to the consumer
or service operator. Never require a live key for development.

## Commands

- Use Node 24.24.0 from `.nvmrc` and npm 11.21.3. Run `npm ci`. The
  `prepare` script builds `dist/` for GitHub installations.
- Run `npm run verify` before a PR. This is CI’s Verify step. It checks
  tool versions and inline suppressions, runs Oxlint, strict TypeScript and
  Vitest in run mode, then builds the SDK. Use mock responses for requests.
- Keep `src/generated/types.ts` aligned with the API specification and keep
  the root and `./errors` entry points loadable. CI packs on the pinned
  build runtime and installs the tarball offline on Node 18.
- Supply options to `RecipeApiClient` directly. There are no application
  environment variables. Never embed an API key in fixtures.

## Deploying

A merge affects unpinned GitHub installs. Get release approval first.
Verify the aggregate and inspect `npm pack --dry-run`. To test a candidate
use `npm pack` and pass the resulting tarball to `scripts/check-package.sh`.
Roll back with a reviewed revert or pin a consumer to a known-good commit.
This repository does not update downstream submodules automatically.
There is no automatic registry publication. The npm prepublish gate checks
the matching version tag on a tested main commit via `scripts/deploy-gate.sh`.

## Database

There is no database and there are no migrations in the SDK.

## Standard

Engineering standard v1, T1 distribution. S1 exception for the public
GitHub installation source. The consumer floor in `engines.node` is
independent of `devEngines.runtime`. Changes go through a squash PR with
**All required checks** passing. Keep the production audit, gitleaks and
Dependabot enabled. Service health and edge checks belong to the API.
