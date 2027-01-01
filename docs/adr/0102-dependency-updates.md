# ADR-0102: Dependency updates

- **Status:** Accepted
- **Related:** [ADR-0101](0101-source-control-and-ci.md)
- **Decides:** Renovate proposes every update to `flake.lock`, the language lock files, and the GitHub Actions, and the quality gate decides.

## Context

A pin that nobody updates goes stale. A stale pin keeps a known bug or a known vulnerability, and a later update has to cross many versions at once.

An update tool proposes a change. The gate of [ADR-0101](0101-source-control-and-ci.md) decides whether it is safe.

## Decision drivers

1. **Every lock.** The tool updates `flake.lock` and its inputs, the lock of each language, and the GitHub Actions.
2. **Grouping.** Small updates of one kind come in one pull request, so the review load stays low.
3. **Schedule.** Updates arrive at a fixed time, not one by one through the week.
4. **No merge by the tool.** A person or the gate merges.

## Considered options

| Option | 1 Every lock | 2 Grouping | 3 Schedule | Verdict |
| --- | --- | --- | --- | --- |
| By hand, with `nix flake update` | Yes, when someone remembers *(reasoned)* | Not applicable | No | Rejected. The pins go stale |
| Dependabot | `flake.lock` since April 2026, with no update of pinned references in `flake.nix` and no security updates for Nix *(documented)* | Yes | Yes | Rejected on driver 1 |
| **Renovate** | **The nix manager and the lock file maintenance cover `flake.lock`. It also updates the language locks and the Actions** *(documented)* | **Yes** | **Yes** | **Chosen** |

Sources:

- Dependabot version updates for Nix: [GitHub changelog, 2026-04-07](https://github.blog/changelog/2026-04-07-dependabot-version-updates-now-support-the-nix-ecosystem).
- The nix manager of Renovate: [Renovate docs](https://docs.renovatebot.com/modules/manager/nix/).

## Decision

`.github/renovate.json` turns on the nix manager and the weekly lock file maintenance. The schedule opens each update pull request before 6 a.m. on Monday. A major version comes alone. Minor and patch updates of the pinned inputs and the Actions come in one pull request.

A scheduled `renovate` workflow runs Renovate in the dev shell, with the `RENOVATE_TOKEN` secret. After each update, `just deps-sync` writes the files that follow the dependencies, so the pull request can pass the gate.

Renovate opens each pull request, the [quality gate](https://glossary.istqb.org/en_US/term/quality-gate) decides, and Renovate merges nothing.

**The source repo is a pinned input too.** The input `template` of `flake.nix` is the repo that this repo was copied from, and `flake.lock` pins its commit. It is not a flake, so it adds no outputs. The weekly lock file maintenance proposes a newer commit like any other input. The `template-drift` check of tabkit then lists each shared file that differs from that commit, and the gate stays red until `just template-sync` copies them. The source repo lists its shared files in its own `template/shared.txt`, and this repo reads that list from the pinned commit. A shared file that this repo changed on purpose is listed in `.config/template-keep.txt` with its reason, and the check skips it.

## Consequences

- Each repo needs the `RENOVATE_TOKEN` secret. Without it, the workflow skips the run, and the pins go stale.
- The token has an end date, so someone replaces it before that date.
- A failing update stays open until someone fixes the code or closes it.

## Rules

- Renovate proposes every update, and it merges nothing.
- Every remote action in a workflow is pinned by its commit SHA, with its version in a comment. Renovate moves the pin. `(CI: lint-prose)`
- `flake.lock` changes only through Renovate or a commit that passes the gate.
- The input `template` of `flake.nix` pins the source repo that this repo was copied from. A shared file that differs from the pinned commit fails the gate. `(CI: ci)`
- A shared file changes only in the source repo, and reaches this repo through `just template-sync` after the pin moves.
- A shared file that this repo changes on purpose is listed in `.config/template-keep.txt`, with a comment that gives the reason.
