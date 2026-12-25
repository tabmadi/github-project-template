# ADR-0002: Tool adoption

- **Status:** Accepted
- **Related:** [ADR-0000](0000-foundations.md), [ADR-0001](0001-documentation-conventions.md)
- **Decides:** Exit cost sorts every tool into three tiers, each tier owes a fixed depth of recorded comparison, and one register lists every tool.

## Context

A tool with no recorded comparison is an assumption, not a decision, per [ADR-0000](0000-foundations.md). A later reader cannot tell why it won, or when the reason stopped being true.

The depth of the record also needs a rule. At ADR depth for every tool, every small library demands a page, and nobody reads the set. With no rule, depth follows how interesting the choice felt. That has no relation to what the choice costs to undo.

This ADR sets the tiers, the depth that each tier owes, the one register, and the grade of a comparison cell. It decides no tool.

## Decision drivers

1. **Depth follows exit cost, not interest.** The effort to write a comparison is proportional to the effort to act on it later.
2. **A machine can check the record.** A parse can tell whether a tool has a register row, and whether the owning ADR holds a comparison table.
3. **A comparison is evidence that an evaluation happened.** A later reader argues the decision again with the losing options and what each one was judged on.
4. **One home per fact.** A tool's tier, licence, and governing body are one fact each, and they belong in one register, per [ADR-0001](0001-documentation-conventions.md).

## Considered options

### How depth is set

| Option | 1 What decides depth | Verdict |
| --- | --- | --- |
| **Tiers by exit cost** | how long removal takes and what it touches | **Chosen.** The same question sets the adoption and its record *(reasoned)* |
| No rule, the author decides | the author | Rejected. Depth follows enthusiasm, and the boring expensive choice gets the thinnest record *(reasoned)* |
| One depth for every tool | nothing | Rejected. Either every linter gets an ADR, or the database gets a line *(reasoned)* |
| A weighted scoring matrix | a numeric total | Rejected. It creates false precision from qualitative trade-offs, and the author chooses the weights after the answer is known *(reasoned)* |

Sources:

- The decision record and its drivers: [MADR](https://adr.github.io/madr/).
- Spending novelty with care: [Choose Boring Technology](https://mcfunley.com/choose-boring-technology).

### Where the record lives

| Option | 4 Found by | Verdict |
| --- | --- | --- |
| **The comparison in the owning ADR, and one register row for each tool** | reading the decision, or the register | **Chosen.** The reasoning sits beside what it decides, and the register lists every tool in one file *(reasoned)* |
| The register only | the register | Rejected. A row cannot hold what each option was judged on *(reasoned)* |
| The ADRs only | reading every ADR | Rejected. A tool with no ADR is invisible *(reasoned)* |

## Decision

### The three tiers

One question sets a tool's tier: **what does its removal cost, and what does it touch.**

| Tier | Exit cost | Touches | Owes |
| --- | --- | --- | --- |
| **1: structural** | months, and possibly user data | the architecture, or state that must be migrated | a full comparison table in the owning ADR, a **named runner-up**, and a register row |
| **2: substitutable** | weeks | one interface, one integration, or one step of the toolchain | a short comparison table in the owning ADR, with the decisive question and the options that answered it differently, and a register row |
| **3: library** | days | code inside one package, or one build step | a register row that names what the tool was picked over |

**The tier is a property of the seam, not of the tool's size.** A database is Tier 1 because the data is in it. A validation library is Tier 3 when its replacement is a mechanical edit inside the packages that import it.

**A Tier 1 tool names its runner-up.** The runner-up is the fallback, recorded before anyone needs it. A Tier 1 table can disqualify every losing option on a hard constraint. The ADR then states that no option survived, and the register row says `none`.

### Evidence grading

A comparison cell that produces a verdict states where its claim comes from:

| Grade | Means | Obligation |
| --- | --- | --- |
| *(measured)* | a number or a result that this repo produced | states its conditions and how to derive it again |
| *(documented)* | read from the option's own documentation, licence, or governing body | carries a citation, because it can become false without notice |
| *(reasoned)* | follows from a fact that the ADR set establishes | carries nothing, because there is nothing external to check |

**Only the decisive cell is graded,** the one that the verdict rests on. A grade on every cell hides which cell decided the row.

### The register

`docs/reference/tool-register.md` lists every tool that the repo runs, builds with, or generates from, at every tier. It records each tool's tier, owning ADR, licence, and governing body. It holds facts and links, never reasoning. The reasoning stays in the owning ADR.

**Licence, governing body, and maturity are recorded and do not veto.** They are evidence about exit cost. A project with one maintainer has a different exit cost from a project that a foundation governs.

**A transitive dependency is not a tool.** The register row above it governs it. A direct dependency on it makes it a Tier 3 adoption with its own row.

**A specification is not a tool.** A format or a protocol that the repo conforms to is compared in the ADR that adopted it, and it has no register row.

## Consequences

### Positive

- Depth is derived, not negotiated. A reviewer asks what removal costs, and the required record follows.
- A missing comparison is visible in one file.
- A *(documented)* cell has a source that a reviewer can read again.

### Negative and Risks

- **Review enforces the tier.** An author can file a tool at Tier 3 to avoid a table. The tier test is one question, and the register shows the claimed tier beside the tool.
- **The register repeats each tool's name in a second file.** Accepted: the copy is one row, a check reads it for drift, and the alternative is a fact with no home.

## Rules

- Every tool that the repo runs, builds with, or generates from has a row in `docs/reference/tool-register.md`, with its tier, owning ADR, licence, and governing body. `(CI: lint-prose)`
- Exit cost sets a tool's tier: **1** is structural, months and possibly user data. **2** is substitutable, weeks behind a stable interface. **3** is library, days inside one package.
- A Tier 1 tool has a full comparison table in its owning ADR and a **named runner-up**. Without a runner-up, the ADR states that no option survived the hard constraints. `(CI: lint-prose)`
- A Tier 2 tool has a short comparison table in its owning ADR, with the decisive question and the options that answered it differently. `(CI: lint-prose)`
- The register row of a Tier 3 tool names what the tool was picked over. No ADR table is owed. `(CI: lint-prose)`
- Every alternative named in a register row appears in the *Considered options* of the owning ADR. `(CI: lint-prose)`
- A comparison cell that produces a verdict is graded *(measured)*, *(documented)*, or *(reasoned)*. Cells that do not decide the row are not graded.
- A *(documented)* claim carries a citation.
- A *(measured)* claim states the conditions it was measured under and how to derive it again.
- Licence, governing body, and maturity are recorded for every tool and do not veto a choice.
- The register row above a transitive dependency governs it. A direct dependency on one makes it a Tier 3 adoption and gives it a row.
- A comparison is a table with prose cells, never a weighted scoring matrix.
