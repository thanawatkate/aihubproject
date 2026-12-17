# aihubproject — project rules

## CI runs locally, not on GitHub

**Rule: do not run CI on GitHub Actions.**

- Before pushing, opening or merging a PR, run `npm run ci:local`. It runs
  typecheck, tests and build. Report the result in the PR description.
- Never merge while a check fails. Do not use `git push --no-verify` unless the
  owner asks.
- Install the pre-push hook once per clone:
  `git config core.hooksPath .githooks`.
- Do not add `push`, `pull_request` or `schedule` triggers to anything in
  `.github/workflows/`. `ci.yml` is manual only (`workflow_dispatch`); do not
  start or re-run it unless the owner asks.
- When a check changes, update `scripts/ci-local.sh` and `ci.yml` together.
