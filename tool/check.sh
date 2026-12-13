#!/usr/bin/env bash
# The one definition of green, run by CI on every pull request and by hand:
# `bash tool/check.sh`. Biome over everything it parses, Prettier over
# .astro, astro check, then the build, which is this site's test: a page that
# does not compile, a misspelt shot or node name and a broken config all fail it.
#
# Locally the tools come through tool/hook.sh (mise pins, node, pnpm). CI
# installs the same pins (mise.toml, package.json) and sets CI, so there they
# are whatever is on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -n "${CI:-}" ]; then run=(); else run=(bash tool/hook.sh); fi

"${run[@]}" pnpm install --frozen-lockfile
"${run[@]}" biome ci --error-on-warnings .
"${run[@]}" pnpm exec prettier --check '**/*.{astro,mdx}'
"${run[@]}" pnpm --silent check
"${run[@]}" pnpm --silent build
