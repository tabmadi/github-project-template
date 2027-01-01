# ADR-0100: Toolchain

- **Status:** Accepted
- **Related:** [ADR-0002](0002-tool-adoption.md)
- **Decides:** Nix with flakes pins every tool and runs every check through tabkit, with the tools on `nixpkgs-unstable` and NixOS machines on stable NixOS.

## Context

A tool choice is worth something only when every machine reproduces it. Four failures matter:

1. A tool resolves from `$PATH`, at whatever version the machine has.
2. Two machines have the same tool version, but the tool links against different system libraries.
3. A check runs only in CI, so every local commit passes it.
4. A pin goes stale because nobody updates it.

A repo can also hold more than one language, ship artifacts, or run its own machines.

## Decision drivers

1. **Pinned.** One lock pins each tool and every library under it, on every machine and in CI.
2. **One mechanism.** The same tool pins the dev tools, builds the artifacts, and describes the machines.
3. **Same checks everywhere.** A check runs the same way on a laptop and in CI, from the files that git tracks.
4. **Native.** Linux runs the tools directly, with no container or VM in the daily loop.
5. **Packages.** The package set holds the tools of every language that a project can use.

## Considered options

### The environment

| Option | 1 Pinned | 2 One mechanism | 3 Same checks | 4 Native | 5 Packages | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| A version manager, such as mise or asdf | Versions only. A tool links against the libraries of the machine *(reasoned)* | Tools only | No sandbox | Yes | Yes | Rejected on driver 1 |
| Dev Containers | Only when the image is built from pins | Tools only *(reasoned)* | Yes | A container in the daily loop and in the editor *(reasoned)* | Yes | Rejected on drivers 2 and 4 |
| devbox or Flox | Yes, through Nix | Nix underneath, behind a second config in its own format *(documented)* | Partly | Yes | The Nix set | Rejected. Each adds a layer with its own config on top of Nix |
| devenv | Yes, through Nix | Nix underneath, behind a second config in the Nix language *(documented)* | Partly | Yes | The Nix set | Rejected, and the runner-up. It adds a layer on top of Nix, but it keeps the Nix lock and store |
| pixi | Yes, through conda-forge | Tools and environments, no machines *(documented)* | No sandbox *(documented)* | Yes | conda-forge | Rejected on drivers 2 and 3 |
| Guix | Yes | Yes | Yes | Yes | Smaller than the Nix set *(documented)* | Rejected on driver 5 |
| **Nix with flakes** | **Yes** | **Packages, images, and machines** | **`nix flake check` in the sandbox** | **Yes** | **The largest set** *(documented)* | **Chosen** |

Sources:

- devbox, Flox, and devenv build on Nix: [devenv](https://devenv.sh/), [Flox](https://flox.dev/), [devbox](https://www.jetify.com/devbox).
- pixi builds on conda-forge: [pixi.sh](https://pixi.sh/).
- The size of each package set: [Repology statistics](https://repology.org/repositories/statistics).

### Flakes

Upstream Nix marks flakes as experimental, with no date to change that. Determinate Nix treats them as stable. In the 2025 community survey, 78.9 percent of the users of an experimental feature use flakes. A flake gives one lock file and one entry point for checks, so this repo uses flakes, and any Nix with flakes enabled runs it.

Sources:

- The status upstream: [LWN, October 2026](https://lwn.net/Articles/1094226/).
- The position of Determinate Systems: [Experimental does not mean unstable](https://determinate.systems/blog/experimental-does-not-mean-unstable).
- The survey: [Discussion of flakes, from the 2025 NixOS Community Survey Report](https://discourse.nixos.org/t/discussion-of-flakes-from-2025-nixos-community-survey-report/78853).

### The shape of the flake and the shared code

| Option | Merges outputs without glue code | Shares code across repos | Verdict |
| --- | --- | --- | --- |
| A plain flake | No. Each output is written for each system *(reasoned)* | Only by copy | Rejected |
| flake-utils | It loops over systems only *(documented)* | Only by copy | Rejected |
| A copy of the shared Nix code in each repo | Not applicable | A copy drifts, and a fix reaches no other repo *(reasoned)* | Rejected |
| **flake-parts, with the tabkit module pinned by a tag** | **Yes, a module system** *(documented)* | **Yes. A fix reaches each repo with a new tag** | **Chosen** |

Sources:

- [flake-parts](https://flake.parts/) and [flake-utils](https://github.com/numtide/flake-utils).

### The channel

| Option | Current tools | Fixes without a release upgrade | Verdict |
| --- | --- | --- | --- |
| The stable release, such as `nixos-26.05` | The versions of the release, older for its six months *(reasoned)* | Security fixes only | Rejected for dev tools. A machine of NixOS follows a stable release |
| **`nixpkgs-unstable`** | **Yes** *(reasoned)* | **Every fix, through the lock** | **Chosen. The lock keeps it pinned, and the [quality gate](https://glossary.istqb.org/en_US/term/quality-gate) decides each update** |

## Decision

`flake.nix` imports the tabkit module, which holds the shared dev shell, git hooks, and checks. The repo adds only its own tools. `flake.lock` pins `nixpkgs` and every other input, so every engineer, CI run, and machine gets the same tools.

`nixpkgs` follows `nixpkgs-unstable`. A repo selects a major line by attribute, and the lock fixes the patch version. A repo that declares NixOS machines adds a second input for the current stable release, such as `nixos-26.05`, and builds every machine from it. A version that `nixpkgs` does not have comes from an overlay in `flake.nix`.

devenv is the runner-up of Nix, per [ADR-0002](0002-tool-adoption.md). It keeps the Nix lock and store, and its config is in the Nix language, so a move to it keeps every pin.

An engineer enters the dev shell with `nix develop`, or with direnv through `.envrc`.

Every check is a derivation under `checks` in `flake.nix`. `nix flake check` builds each one in the Nix sandbox from the files that git tracks. So a local change that git does not track cannot make a check pass.

Nix builds one derivation at a time unless its config says otherwise. `just ci` passes `--max-jobs auto`, so the checks build in parallel, one job for each core. The setting lives in the repo, so every laptop and every runner gets it without a change to its own Nix config.

A repo uses the layers of Nix that its kind needs:

| Kind of repo | Builds its artifacts with Nix | Declares its machines with NixOS |
| --- | --- | --- |
| A library or a tool with no deploy | Not applicable | Not applicable |
| An app that a managed provider runs | When the provider takes an image | No. The provider runs the machine |
| An app on its own machines, with no orchestrator | Yes | Yes |
| An app on an orchestrator | Yes | Only the hosts outside the cluster |

## Consequences

- Every engineer installs Nix with flakes. This repo is built and tested on one Linux x86-64 laptop. Another OS or CPU may need small changes, and the team that owns the repo makes them.
- The first `nix develop` downloads every tool. Each later run reuses the store.
- CI downloads every tool on each run unless the workflow has a binary cache.
- A change to a shared hook or check reaches the repo only when the tabkit input moves to a new tag.
- A tool update from `nixpkgs-unstable` can fail the gate. The lock keeps the old version until the update passes.
- Replacing tabkit takes a new ADR and a `flake.nix` without the import.

## Rules

- The flake builds for `x86_64-linux` only. No file works around another OS or CPU.
- Every tool comes from the dev shell of `flake.nix`, never from a second version manager.
- `flake.lock` is committed. Renovate updates it, and the quality gate decides.
- Every check is a derivation under `checks` in `flake.nix`. `(CI: ci)`
- `just ci` builds the checks in parallel with `--max-jobs auto`.
- The shared Nix code comes from the tabkit module at a tag, never from a copy.
- A NixOS machine builds from the current stable NixOS release, never from `nixpkgs-unstable`.
