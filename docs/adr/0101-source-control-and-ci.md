# ADR-0101: Source control and CI

- **Status:** Accepted
- **Related:** [ADR-0001](0001-documentation-conventions.md), [ADR-0100](0100-toolchain.md), [ADR-0103](0103-tasks.md)
- **Decides:** Git hooks and the Actions runner of the forge run `just ci`, cocogitto checks every title, gitleaks blocks secrets, and two files hold the labels.

## Context

A check that runs only in CI fails after the push, when the author has moved on. A check that runs only in a hook binds only the machine where the hook is installed. So the same checks run at commit time, at push time, and in CI.

A commit history with free-form messages has no reliable type. A release tool and a reviewer then read each message by hand.

A secret in a commit stays in the history after a later commit removes it.

People in different roles use the same tracker to make different decisions, per a [study of issue tracking](https://amy.voida.com/wp-content/uploads/2013/04/issueTracking-cscw10.pdf). GitLab checks that readers can understand the problem and expected result, per its [refinement checklist](https://handbook.gitlab.com/handbook/engineering/devops/verify/pipeline-execution/#checklist-for-refining-issues).

## Decision drivers

1. **Pinned.** The hook runner and every hook come from the lock of [ADR-0100](0100-toolchain.md), with no second package manager.
2. **Outside the shell.** A hook works in any terminal and in an editor, inside the dev shell or not.
3. **One tool per job.** A tool with no runtime beyond a single binary wins over one that needs Node.js or Python.
4. **Open.** The license lets any project use the tool with no condition on its own code.

## Considered options

### The hook runner

| Option | 1 Pinned | 2 Outside the shell | 3 Runtime | Verdict |
| --- | --- | --- | --- | --- |
| husky | npm only | Needs Node.js on `PATH` *(documented)* | Node.js | Rejected |
| pre-commit | It downloads hook environments itself *(documented)* | Yes | Python *(documented)* | Rejected on drivers 1 and 3 |
| lefthook | Yes, from `nixpkgs` | Only when each command reaches its tool *(reasoned)* | A single binary | Rejected. Each command needs the dev shell or a wrapper |
| **git-hooks.nix with prek** | **Yes. Each hook is a store path** *(documented)* | **Yes** | **A single binary** | **Chosen** |

Sources:

- prek is a Rust rewrite of pre-commit, compatible with its config: [prek](https://github.com/j178/prek).
- git-hooks.nix declares hooks in a flake: [cachix/git-hooks.nix](https://github.com/cachix/git-hooks.nix).

### The commit convention and its check

| Option | Machine-readable type | 3 Runtime | Verdict |
| --- | --- | --- | --- |
| Free-form messages | No *(reasoned)* | Not applicable | Rejected |
| Conventional Commits with commitlint | Yes | Node.js *(documented)* | Rejected on driver 3 |
| Conventional Commits with committed | Yes | A single binary | Rejected. It checks style and has no changelog or bump *(documented)* |
| **Conventional Commits with cocogitto** | **Yes** | **A single binary** | **Chosen. It checks each message, a range of commits, and the pull request title** *(documented)* |

Sources:

- [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/), [cocogitto](https://docs.cocogitto.io/), [commitlint](https://commitlint.js.org/).

### The secret scan

| Option | 3 Runtime | 4 Open | Verdict |
| --- | --- | --- | --- |
| trufflehog | A single binary | AGPL-3.0 *(documented)* | Rejected on driver 4. It also verifies each secret live, which a commit hook does not need |
| detect-secrets | Python *(documented)* | Apache-2.0 | Rejected on driver 3 |
| **gitleaks** | **A single binary** | **MIT** *(documented)* | **Chosen. It scans a staged change in a hook and the working tree in a check** |

Sources:

- [gitleaks](https://github.com/gitleaks/gitleaks), [trufflehog](https://github.com/trufflesecurity/trufflehog), [detect-secrets](https://github.com/Yelp/detect-secrets).

### The quality gate

The CI check that every change must pass is a [quality gate](https://glossary.istqb.org/en_US/term/quality-gate).

| Option | Gate for a contributor without the hooks | Verdict |
| --- | --- | --- |
| The `pre-push` hook only | No. `--no-verify` and a missing hook skip it *(reasoned)* | Rejected as the only gate. The hook stays, for early feedback |
| A CI system outside the forge | Yes, with a second login and a second config *(reasoned)* | Rejected. The repo lives on one forge, and its CI is built in |
| **The Actions runner of the forge, running `just ci`** | **Yes** *(reasoned)* | **Chosen. One step after setup, so CI and a laptop run the same command** |

## Decision

| When | What runs |
| --- | --- |
| Commit | The `pre-commit` hook runs the fast checks on the staged files. The `commit-msg` hook runs `cog verify` and rejects a message with a body |
| Push | The `pre-push` hook runs `cog check` on the new commits, rejects a commit with a body, and runs `just ci` |
| CI | The `check` workflow runs `lint-pr-title` and `just ci` inside `nix develop`, on every push to `master` and on every pull request. Slower jobs run in other workflows, per [ADR-0103](0103-tasks.md) |

tabkit declares the hooks, and entering the dev shell installs them. Each hook calls its tool by its Nix store path.

Before the first push, `cog check` checks every commit. After it, `cog check` checks only the commits that the push adds, so older history can predate the convention.

CI also checks the pull request title with `cog`, because the title becomes the squash commit. The title reaches the shell only through an environment variable. The squash commit is the title alone, with no body, like every other commit. The project setup sets this on the forge.

**A title names no issue.** The forge adds the pull request reference to the squash commit, and the pull request links its issue. A commit title or a pull request title that also names the issue says the same thing twice. Only the pull request body names the issue, with a closing keyword such as `Closes #123` when the pull request resolves it.

**An issue title is plain language.** It names the problem or the outcome, such as `Console shows a blank page after sign-in`. An issue can close without a pull request, so its title is not a commit title. The issue forms set the kind of request through labels. An agent that files an issue through a CLI or an API uses the fields and labels of the matching form.

Issue forms ask for the context and expected result in Simple English, per [ADR-0001](0001-documentation-conventions.md). Reporters can leave the finish check for the team to write during refinement.

**The labels are a committed file.** `.github/labels.yml` holds the labels that every repo shares, in two scopes. An issue holds one label of each scope.

| Scope | Says | Labels |
| --- | --- | --- |
| `kind/` | What the work is | `feature`, `bug`, `chore` |
| `status/` | Where the issue stands | `triage`, `todo`, `doing`, `review`, `blocked` |

| Kind | Holds |
| --- | --- |
| `feature` | a new capability, or a change to one |
| `bug` | behaviour that does not match what was decided |
| `chore` | work that changes no product behaviour, such as infra, CI, docs, or dependencies |

A repo adds its own labels in `.github/labels.extra.yml`. `just labels` makes the labels of the forge match both files and deletes every other label. A label that is not in a file does not exist.

The three issue forms set `kind/feature`, `kind/bug`, or `kind/chore`, and `status/triage`. Renovate sets `kind/chore`.

The pull request template asks for a summary, the checks that the author ran with their results, and the related issue.

**CI can read and write a binary cache.** The repository variables `NIX_CACHE_URL` and `NIX_CACHE_PUBLIC_KEY` add a cache as a substituter, so a job downloads the paths that an earlier job built. After `just ci` on a push to `master`, `just cache-push` uploads the paths that the job built, with the OIDC token of the job. A failed push fails the job, so the commit that left the cache short shows it. Without the variables, the cache settings are empty, and the gate runs with no cache. The tabkit module holds the cache server and the push.

## Consequences

- A push runs the full gate locally first, so a slow gate makes every push slow. `git push --no-verify` skips it, and CI still runs it.
- A repo that turns the Actions runner of the forge off has the hook as its only gate.
- gitleaks scans the working tree in the local recipe, so it also reads files that git ignores. Its config skips build output, installed dependencies, and lock files.

## Rules

- The git hooks are declared in `flake.nix`, through tabkit.
- Commit messages and pull request titles follow Conventional Commits with the types in `.config/cog.toml`. `(ref: Conventional Commits 1.0.0)`
- A commit message is a title only, with no body. The squash commit of a pull request is its title and the pull request reference.
- A commit title and a pull request title name no issue and no pull request. Only the pull request body names the issue.
- A pull request title has no `#` before a number. `(CI: lint-pr-title)`
- The labels of a repo are `.github/labels.yml` and `.github/labels.extra.yml`. No label exists on the forge that is not in them.
- Before a label leaves the files, every issue that carries it moves to a label that stays. `just labels` deletes the label from every issue.
- An issue title is plain language, with no Conventional Commits prefix. An issue filed through a CLI or an API uses the fields and labels of the matching form.
- An issue opens with what needs to change, who it affects, and why it matters. Technical details follow.
- A scheduled issue states how the team checks that the work is done.
- A pull request states its verification, and uses `Closes #123` when it resolves an issue.
- The `check` workflow runs only `lint-pr-title` and `just ci` after setup. A push to the binary cache may follow, and a failed push fails the job. Slower jobs run in other workflows, per [ADR-0103](0103-tasks.md). `(CI: ci)`
- A binary cache is turned on by repository variables, never by a value in a committed file.
- A workflow never puts event text, such as a pull request title, directly into a `run` script. `(CI: ci)`
- A secret never enters a commit. `(CI: lint-secrets)`
