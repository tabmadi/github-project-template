# ADR-0701: Product design and discovery

- **Status:** Accepted
- **Related:** [ADR-0001](0001-documentation-conventions.md)
- **Decides:** Design is authored in the repo, and product research is dated evidence with its sources that binds nothing until an ADR cites it.

## Context

A team studies the outside world before it decides: users, other products, the market. That study is not a decision. If a research document can justify a change by itself, nobody can tell which part of it still holds, or who agreed to it.

Research also goes stale without a signal. Another product changes its interface, and the notes about it still read as current.

## Decision drivers

1. **One kind of authority.** A decision is an ADR, and nothing else binds the repo.
2. **Evidence shows its age.** A reader can tell when an observation was true.
3. **No work for its own sake.** A repo writes research only when a decision needs it.

## Considered options

| Option | 1 One authority | 2 Shows its age | 3 Only when needed | Verdict |
| --- | --- | --- | --- | --- |
| **Dated research in its own genre, which binds nothing until an ADR cites it** | **Yes** | **Yes** | **Yes** | **Chosen** *(reasoned)* |
| Research inside the ADRs | Yes | No. The ADR outlives the evidence | Yes | Rejected on driver 2. An ADR cites the evidence instead *(reasoned)* |
| A fixed set of research documents | No. A required document reads as a requirement | Yes | No | Rejected on drivers 1 and 3 *(reasoned)* |

## Decision

**Design is authored in the repo.** No external design tool is a source of truth, and no file outside the repo specifies a screen. A design kept in another tool is a second description of the product, and the two drift apart.

**Research lives in `docs/research/`, in a genre of its own, per [ADR-0001](0001-documentation-conventions.md):** dated observations of the outside world, with their sources. Each document carries an `as-of` date.

**What the product is to be is an ADR in the `17xx` block.** Who it serves, the problem, the outcome, the scope, and the price are decisions, and each cites its research. The chain follows Teresa Torres, *Continuous Discovery Habits*. Each product ADR uses the [MADR](https://adr.github.io/madr/) form, which records any decision.

**A product that has `1700-product.md` says in it what the product is now:** who it serves, the problem, the scope, and the main flow. It holds the content of a business requirements specification, [ISO/IEC/IEEE 29148](https://www.iso.org/standard/72089.html) clause 9.3. A later product ADR that changes one of these updates it in the same change, so one page stays current.

**A document from a client, a regulator, or a provider lives in `docs/research/sources/`, word for word.** Each original sits beside its translation, and the original wins when they differ. A change corrects only a translation error or removes a credential. The linters skip this folder and no other. A summary in `docs/research/` gives each requirement of a source an ID and the section it came from, so an ADR can cite it.

**A product that adopts words keeps them in `docs/reference/glossary.md`.** Each row holds a term, its meaning, and the words not to use for it, like the preferred and deprecated terms of ISO 10241-1. Research records the words of a domain as it finds them. Only the glossary adopts one.

**Research binds nothing.** A finding becomes binding only when an ADR cites it in its context. From then on, the decision is the law, not the evidence.

**No research document is mandatory,** and none is generated into a repo that did not ask for it. Research that nobody needed is not a gap.

**Third-party material stays internal.** Screenshots and copy from another product are that product's marks. They are kept for research and are never reachable from a public surface.

## Consequences

### Positive

- A reader always knows what binds the repo: the ADRs.
- A stale finding shows its date.

### Negative and Risks

- **Research goes stale without a signal.** The `as-of` date is the only mitigation, and review holds it.
- **`1700-product.md` changes after it is accepted,** unlike other ADRs in the MADR practice. The gain is one current page of the product. Git keeps each earlier version.
- **The linters do not check a source,** so a style fault in a translation stays.

## Rules

- Design is authored in this repository. No external design tool is a source of truth, and no file outside the repository specifies a screen.
- Product research lives in `docs/research/` and carries an `as-of` date and its sources. It binds nothing until an ADR cites it.
- A product decision is an ADR in the `17xx` block: who the product serves, the problem, the outcome, the scope, and the price. It cites the research behind it.
- A product that has `1700-product.md` states in it who the product serves, the problem, the scope, and the main flow. A product ADR that changes one of them updates it in the same change.
- A document from a client, a regulator, or a provider lives word for word in `docs/research/sources/`, beside its translation, and the original wins. tabkit and rumdl skip that folder.
- A product that adopts words keeps them in `docs/reference/glossary.md`, each with its meaning and the words not to use.
- No research document is mandatory, and none is generated into a repo that did not ask for it.
- Third-party screenshots and copy kept as research are not reachable from any public surface.
