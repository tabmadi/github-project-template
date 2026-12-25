# ADR-0203: Policy enforcement

- **Status:** Accepted
- **Related:** [ADR-0001](0001-documentation-conventions.md), [ADR-0101](0101-source-control-and-ci.md)
- **Decides:** Each rule is enforced at one layer, the earliest that its party cannot bypass, review holds the rest, and one table states the security standing.

## Context

A repo has several layers that can enforce a rule: the editor, the git hooks and the CI gate of [ADR-0101](0101-source-control-and-ci.md), the permissions of a tool or an agent, a runtime check, and review. Each ADR decides how to check its own rules. None decides which layer may hold which class of rule.

That gap has two failure modes. A rule lands in a layer that its party can skip, so it is advice, not enforcement. Or a rule lands in two layers, and the second copy drifts from the first until nobody trusts either.

## Decision drivers

1. **A rule fails as early as it can.** Feedback before a merge is cheaper than feedback after a deploy.
2. **The constrained party cannot skip the layer.** A check that the party can go around does not constrain it.
3. **One layer for each class of rule.** A rule checked in two places is two rules, and they agree until they do not.
4. **No component only for enforcement.** A mechanism that already exists wins over a new one that expresses the same rule.

## Considered options

| Option | 1 Early | 2 Cannot be skipped | 3 One layer | Verdict |
| --- | --- | --- | --- | --- |
| **The earliest layer that the constrained party cannot bypass, one layer for each class** | **Yes, up to the layer that cannot be skipped** | **Yes** | **Yes** | **Chosen. Where early and unskippable conflict, unskippable wins** *(reasoned)* |
| Every rule in the CI gate | Yes | No for a rule about a runtime or an outward action, which happens outside the repo | Yes | Rejected on driver 2 *(reasoned)* |
| Every rule in one policy engine | No | Yes | Yes | Rejected on drivers 1 and 4. Its outage also blocks every change, including the fix *(reasoned)* |
| Every rule in review | No | Yes | Yes | Rejected on driver 1. Review tires, and a tired reviewer misses a rule *(reasoned)* |

## Decision

**A rule is enforced at the earliest layer that its constrained party cannot bypass.** Earliest, because early feedback is cheap. Cannot bypass, because that makes it enforcement and not advice. When the two conflict, the layer that cannot be bypassed wins.

**A rule appears at one layer.** The losing layer does not carry a weaker copy for feedback. A second check is allowed only when it has a different subject. A lint of a file that a person edits and a runtime check of what the file produced are two subjects, not two copies. A git hook that runs the same recipe or tool config as the gate is the same check, run earlier. It is not a second copy. The rule bans a second implementation.

**A rule names its layer.** In the `Rules` list, `(CI: <task>)` names a check of the gate and `(enforced: <mechanism>)` names a runtime or permission layer, per [ADR-0001](0001-documentation-conventions.md). Review enforces a rule with no annotation.

**A rule that fails in review twice gets a check** at the earliest layer that can hold it.

**No component is added only to enforce** a rule that an existing mechanism already enforces.

The ADR that owns each mechanism decides what that mechanism does. A platform ADR with this number assigns its own layers to its classes of rule.

### The security standing shows what holds

**The repo states its security standing in `docs/reference/security-standing.md`.** It has a fixed row for each area: the 17 chapters of OWASP ASVS 5.0, then the areas outside it. Each row states whether the area applies, the target that an ADR claims, the status, the evidence, and the date of the last check. A gap shows in that one table.

**The repo claims no security bar unless an ADR claims one.** The Target of a row cites that ADR. With no claim, the Target says `not claimed`, so the lack of a bar reads as a decision and not as an omission.

| Option | Verdict |
| --- | --- |
| **One table with a fixed row for each area** | **Chosen.** No area goes unstated, and the repo adopts more security one row at a time *(reasoned)* |
| The standing as prose in `SECURITY.md` | Rejected. Prose holds no status for each area, so a gap hides in a sentence *(reasoned)* |
| The OpenSSF `SECURITY-INSIGHTS.yml` | Rejected. It records facts for tools, not a status for each area, and it would be a second copy *(reasoned)* |
| Rows only for the areas that apply | Rejected. An area left out reads the same as an area never considered, and a new web surface changes the shape and not a row *(reasoned)* |

## Consequences

### Positive

- A reviewer of a new rule answers one question: which class of rule this is. The layer follows.
- An agent or a person meets most rules as a failed check, not as a review comment.

### Negative and Risks

- **Review enforces the choice of layer.** A rule can sit at the wrong layer, and nothing rejects it. The annotation makes the mistake visible in a diff.
- **A check in the gate fails open.** A check that did not run counts as passed. The class of rules that the gate holds is the class where that is acceptable.
- **The table is only as true as its last check.** A row that nobody examined says `never`, and review keeps the Checked column true.

## Rules

- Every rule is enforced at one layer: the earliest layer that its constrained party cannot bypass. A second implementation at another layer is not added for feedback. A hook that runs the same recipe or tool config as the gate is the same check run earlier, not a second copy.
- A rule carries the annotation of the layer that enforces it. Review enforces a rule with no annotation. `(ref: ADR-0001)`
- A rule that fails in review twice gets a check at the earliest layer that can hold it.
- No component is added whose only purpose is to enforce a rule that an existing mechanism already enforces.
- The repo states its security standing in `docs/reference/security-standing.md`, with the rows and columns that tabkit holds. `(CI: lint-prose)`
- The repo claims no security bar unless an ADR claims one. A Target in the security standing cites that ADR.
