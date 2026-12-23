# Every task, per ADR-0103. A recipe that calls a tool runs only inside the dev shell of flake.nix.

set shell := ["bash", "-euo", "pipefail", "-c"]

import? 'template/justfile'

# List the recipes
default:
    @just --list

# Build the dev shell and install the git hooks
setup:
    nix develop --command true

# Fetch every tool of the dev shell now, before work offline. Otherwise each one is fetched on its first use
tools-fetch: in-shell
    tabkit-tools fetch

# Apply every formatter
format: in-shell
    rumdl check --fix .
    nixfmt $(git ls-files '*.nix')
    dprint fmt
    just --fmt

# Prose, comments, and ADRs, per ADR-0001
lint-prose: in-shell
    tabkit check

# Markdown structure and formatting, per ADR-0001
lint-md: in-shell
    rumdl check .

# Scan the working tree for committed secrets
lint-secrets: in-shell
    gitleaks dir . --no-banner

# JSON, JSONC, TOML, and YAML format, per ADR-0104
lint-data: in-shell
    dprint check

# Nix format, per ADR-0104
lint-nix: in-shell
    nixfmt --check $(git ls-files '*.nix')

# justfile format, per ADR-0104
lint-just:
    just --fmt --check

# Run every linter
lint: lint-prose lint-md lint-secrets lint-data lint-nix lint-just

# Run the tests
test:
    @echo "No tests"

# The fast gate: run it before you finish a change
check: lint test

# Run exactly what CI runs: every check of flake.nix, in the Nix sandbox
ci:
    nix flake check --print-build-logs --max-jobs auto

# Push what CI built to the binary cache, per ADR-0101. Without NIX_CACHE_URL it does nothing
cache-push: in-shell
    nix-cache-push

# Make the labels of the forge match .github/labels.yml and .github/labels.extra.yml, per ADR-0101. It deletes every other label
labels: in-shell
    tabkit-labels --prune

# The pull request title, which becomes the squash commit, per ADR-0101
lint-pr-title: in-shell
    if [[ "$PR_TITLE" =~ \#[0-9] ]]; then echo "error: the pull request title names an issue. Link the issue in the body, per ADR-0101." >&2; exit 1; fi
    git config user.name "$GITHUB_ACTOR"
    git config user.email "$GITHUB_ACTOR@users.noreply.github.com"
    cog --config .config/cog.toml verify "$PR_TITLE"

# Run Renovate over this repository, per ADR-0102. The renovate workflow calls it
ci-renovate: in-shell
    nix run --inputs-from . nixpkgs#renovate

# Write the files that follow a dependency change, per ADR-0102. This repo has none
deps-sync:
    @true

# Pin the template that this repo came from to one commit, per ADR-0102
template-pin rev: in-shell
    tabkit-template pin {{ rev }}

# List each shared file that differs from the pinned template, per ADR-0102
template-drift: in-shell
    tabkit-template drift

# Copy each shared file that differs from the pinned template, per ADR-0102
template-sync: in-shell
    tabkit-template sync

[private]
in-shell:
    @test -n "${IN_NIX_SHELL:-}" || { echo "Enter the dev shell first: run nix develop, or allow direnv." >&2; exit 1; }
