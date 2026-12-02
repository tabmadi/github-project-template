# ADR-0112: Release and versioning

- **Status:** Accepted
- **Related:** [ADR-0101](0101-source-control-and-ci.md), [ADR-0103](0103-tasks.md)
- **Decides:** A repo that releases has one CalVer line derived from Conventional Commits, and SemVer is kept for anything published for an outside party to pin.

## Context

A version answers two different readers. A person asks when a build was made and what changed. A tool that pins a dependency asks whether an update can break it.

A repo that gives each part its own version line has many numbers that nobody keeps in step. A repo that uses SemVer for an application spends review time on whether a change is minor or major, and no consumer reads the answer.

[ADR-0101](0101-source-control-and-ci.md) already checks every commit message as a Conventional Commit. The commit history therefore holds the type of each change, and a release can read it.

## Decision drivers

1. **One version per release.** A reader names the state of the whole repo with one value.
2. **A version tells its reader what it promises.** A date promises nothing about compatibility. A SemVer number promises a contract to whoever pins it.
3. **No new tool.** The release reads the commits that ADR-0101 already checks.
4. **A person decides when to release.** A merge is not a release.

## Considered options

| Option | 1 One version | 2 Honest promise | 3 No new tool | Verdict |
| --- | --- | --- | --- | --- |
| **One CalVer line for the repo, and SemVer only for what an outside party pins** | **Yes** | **Yes. A date for an application, a contract for a library** | **Yes. cocogitto reads the commits** | **Chosen** *(reasoned)* |
| SemVer for everything | Yes | No. An application has no consumer who reads the promise | Yes | Rejected on driver 2 *(reasoned)* |
| One version line for each component | No | Partly | Yes | Rejected on driver 1 *(reasoned)* |
| A release on every merge, by a bot | Yes | Yes | Needs a release service | Rejected on drivers 3 and 4 *(reasoned)* |

Sources:

- The commit convention: [Conventional Commits](https://www.conventionalcommits.org/).
- Calendar versions: [CalVer](https://calver.org/).
- Semantic versions: [SemVer](https://semver.org/).

## Decision

**The repo has one release version, CalVer `vYYYY.0M.MICRO`.** `v2026.07.0` is the first release of July 2026, and `v2026.07.1` is the second. A part of the repo has no version of its own. Where a build tool needs a version field, the release writes the current CalVer into it.

**A breaking marker heads the changelog and asks for review.** Under CalVer it computes no version bump.

**SemVer is for an outside pinner.** A library, a package, or a tool that another repo pins by version uses SemVer. It has its own tag from the first release that anyone can pin.

**A person cuts a release.** No merge releases anything by itself. A release tag is the only input of a production deploy.

**One changelog.** A repo that releases keeps one `CHANGELOG.md` at its root, generated from the commits, newest first.

**A hotfix starts from the release tag,** not from the default branch.

## Consequences

### Positive

- One value names the state of the repo, in a support request, a log, or a deploy.
- Nobody argues whether an application change is minor or major.

### Negative and Risks

- **A CalVer number says nothing about compatibility.** Accepted for an application, because its users do not pin it. A part that an outside party pins moves to SemVer.

## Rules

- Every commit on the default branch is a valid Conventional Commit, per ADR-0101. `(ref: Conventional Commits 1.0.0)`
- A repo that releases has one release version, CalVer `vYYYY.0M.MICRO`, with no version line for each part. `(ref: CalVer)`
- A breaking marker heads the changelog and asks for review. Under CalVer it computes no version bump.
- Anything published for an outside party to pin uses SemVer with its own tag. `(ref: SemVer)`
- A person cuts each release. A merge never releases anything by itself.
- A repo that releases keeps one `CHANGELOG.md`, generated from the commits, newest first. `(ref: Keep a Changelog)`
- A hotfix branches from the release tag, not from the default branch.
