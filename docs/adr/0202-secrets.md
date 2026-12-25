# ADR-0202: Secrets

- **Status:** Accepted
- **Related:** [ADR-0101](0101-source-control-and-ci.md)
- **Decides:** No plaintext secret enters a commit, a register holds the home of each credential, and every key of a person has an offline backup.

## Context

A secret in a commit stays in every clone and every fork, even after a later commit removes it. A secret that lives only in one person's memory or on one laptop is lost with that person or that laptop.

A repo also needs credentials that no program reads: a registrar login, a recovery code, an account with a provider. Nobody finds them in the code, so they need a place that says where each one lives.

## Decision drivers

1. **A leak is prevented before it happens.** Removal after a push does not remove a secret from the history.
2. **Every credential can be found.** A reader learns where each one lives without asking a person.
3. **A loss is survivable.** The loss of one laptop or one person does not lock the repo out of its own systems.

## Considered options

| Option | 1 Prevents a leak | 2 Can be found | 3 Survives a loss | Verdict |
| --- | --- | --- | --- | --- |
| **A secret scan on every commit, a register of homes, and offline backups of human keys** | **Yes** | **Yes** | **Yes** | **Chosen** *(reasoned)* |
| Plaintext values in a private repo | No. Every clone and every fork holds them | Yes | Yes | Rejected on driver 1 *(reasoned)* |
| A shared password manager as the only record | Yes | Only for people with access | Only while the service is reachable | Rejected on driver 3. A recovery credential stored only inside what it recovers is unreachable when it is needed *(reasoned)* |

Sources:

- A removed secret stays in the history of git: [GitHub docs, removing sensitive data](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository).

## Decision

**No plaintext secret enters a commit.** The secret scan of [ADR-0101](0101-source-control-and-ci.md) checks every staged change and the whole tree. A value that a program needs comes from the environment or from a file that git ignores, such as `.env`. A platform ADR with this number can also name an encrypted file that git tracks.

**A platform also scans the whole git history in its gate.** The tree scan checks that the next change is clean. The history scan finds an old secret that was committed and never rotated, because a later commit does not remove it. The gate runs it from a checkout that holds every commit.

**A credential that no machine reads has a row in `docs/reference/credential-register.md`.** The row names the credential and its home, never its value.

**A recovery credential is held outside what it recovers.** A credential that reaches or repairs the infrastructure of the repo is also held offline.

**A private key that a person holds has an offline backup.** The loss of its laptop is otherwise a total loss.

**Access ends with rotation.** When a person leaves, every secret that the person could read is rotated, whatever the reason for the departure.

## Consequences

### Positive

- A leak is stopped at the commit, the cheapest point.
- A new maintainer finds every credential without asking anyone.

### Negative and Risks

- **The scan can miss a secret in an unknown format.** Review holds what the scan misses.
- **Rotation at departure costs time.** Accepted: a secret that someone outside the team can read is no longer a secret.

## Rules

- No plaintext secret value appears in a committed file. `(CI: lint-secrets)`
- A credential that no machine reads is registered in `docs/reference/credential-register.md` with its home, never its value.
- A credential that reaches or repairs the infrastructure of the repo is also held offline. A recovery credential stored only inside what it recovers is unreachable when it is needed.
- Every private key that a person holds has an offline backup.
- A private key is never stored in a shared service.
- When a person leaves, every secret that the person could read is rotated, whatever the reason for the departure.
