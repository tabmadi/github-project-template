# ADR-0701: Product design and discovery

- **Status:** Accepted
- **Related:** [ADR-0001](0001-documentation-conventions.md)
- **Decides:** Product research is dated evidence with its sources, and it binds nothing until an ADR cites it.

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
| A fixed set of research documents in every repo | No. A required document reads as a requirement | Yes | No | Rejected on drivers 1 and 3 *(reasoned)* |

## Decision

**Research lives in `docs/research/`, in a genre of its own:** dated observations of the outside world, with their sources. Each document carries an `as-of` date.

**What the product is to be is an ADR in the `17xx` block.** Who it serves, the problem, the outcome, the scope, and the price are decisions, and each cites its research. The chain follows Teresa Torres, *Continuous Discovery Habits*. The first product ADR follows the business requirements outline of [ISO/IEC/IEEE 29148](https://www.iso.org/standard/72089.html), clause 8.2, in the [MADR](https://adr.github.io/madr/) form that records any decision.

**Research binds nothing.** A finding becomes binding only when an ADR cites it in its context. From then on, the decision is the law, not the evidence.

**No research document is mandatory,** and none is generated into a repo that did not ask for it. Research that nobody needed is not a gap.

**Third-party material stays internal.** Screenshots and copy from another product are that product's marks. They are kept for research and are never reachable from a public surface.

## Consequences

### Positive

- A reader always knows what binds the repo: the ADRs.
- A stale finding shows its date.

### Negative and Risks

- **Research goes stale without a signal.** The `as-of` date is the only mitigation, and review holds it.

## Rules

- Product research lives in `docs/research/` and carries an `as-of` date and its sources. It binds nothing until an ADR cites it.
- A product decision is an ADR in the `17xx` block: who the product serves, the problem, the outcome, the scope, and the price. It cites the research behind it.
- No research document is mandatory, and none is generated into a repo that did not ask for it.
- Third-party screenshots and copy kept as research are not reachable from any public surface.
