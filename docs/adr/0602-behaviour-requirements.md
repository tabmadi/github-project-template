# ADR-0602: Behaviour requirements

- **Status:** Accepted
- **Related:** [ADR-0001](0001-documentation-conventions.md)
- **Decides:** What the code does is a list of EARS requirements with IDs, a test cites each ID, and tabkit checks the trace.

## Context

Four questions about a repo need a home. An ADR says why the repo works as it does. A contract or a type gives the exact shape of the data. A guide says how a person does a task. The fourth question has no home: what the code does. Examples are which caller gets refused, and what a rejected request leaves behind.

Prose that describes behaviour drifts from the code, because nothing checks it. A test checks behaviour, but a reader cannot scan a test suite for the rules it holds.

## Decision drivers

1. **No drifting prose.** Every stated behaviour has proof.
2. **One place to read.** A person or a coding agent learns what a part must do from one file.
3. **Reviewable.** A change of behaviour shows as a short diff before the code diff.

## Considered options

| Option | 1 No drift | 2 One place | 3 Reviewable | Verdict |
| --- | --- | --- | --- | --- |
| **EARS sentences with IDs in a table, and a test that cites each ID** | **Yes. A check traces each ID to a test** | **Yes** | **Yes** | **Chosen** *(reasoned)* |
| Free prose in the README | No | Yes | No | Rejected on driver 1 *(reasoned)* |
| The tests alone | Yes | No. The rules hide in the code of the tests | No | Rejected on drivers 2 and 3 *(reasoned)* |
| Gherkin feature files | Yes | Yes | Yes, with a runner for each language | Rejected. It adds a step layer and a runner for each language *(reasoned)* |

Sources:

- The sentence patterns: [EARS](https://alistairmavin.com/ears/).

## Decision

### Where behaviour lives

Behaviour lives in a `requirements.md` beside the code that it describes, or in a file under `docs/requirements/`. A repo picks one layout for each kind of behaviour and keeps it. Behaviour across parts always lives in `docs/requirements/`.

### The form

Every requirement uses one EARS pattern, in the present tense, because an ADR states law as fact, not with `shall`.

| Pattern | Form |
| --- | --- |
| Ubiquitous | `The <subject> <response>.` |
| Event | `When <trigger>, the <subject> <response>.` |
| State | `While <state>, the <subject> <response>.` |
| Unwanted | `If <condition>, the <subject> <response>.` |
| Optional | `Where <feature is on>, the <subject> <response>.` |

A requirement is one row in a two-column table: the ID, then the sentence. A requirement states observable behaviour: a result, a refusal, a state change, an order of effects, or what a failure leaves behind. It does not restate the shape of the data or the reason of an ADR.

### Identifiers

An ID is the prefix of its file, a hyphen, and three digits: `ORD-003`. Each file declares its prefix, of two to four capital letters, and no two files share one.

**An ID names one meaning.** A requirement whose meaning changes gets a new ID, and a retired ID is not used again. So a test that still cites the old ID fails the trace and is reviewed again.

### The trace

A test cites a requirement by its ID in the test name. tabkit checks the trace in both directions: every requirement has a citing test, and every cited ID exists. A requirement with no test is a claim with no proof, so the gate is red until the test exists.

### How behaviour changes

A pull request that changes behaviour changes the requirements, the tests, and the code together. The diff of the requirements is the proposal that a reviewer reads first. No proposal, plan, or task file is committed.

## Consequences

### Positive

- A coding agent reads one file to learn what a part must do, and runs the tests of one ID to check its change.
- A deleted test cannot remove a rule unseen, because the orphaned requirement turns the gate red.

### Negative and Risks

- **The check proves that a test cites a requirement, not that the test proves it.** Review holds this.
- **Behaviour that no test covers cannot be written down.** Accepted: a requirement with no proof is the drifting prose that driver 1 rejects.

## Rules

- Behaviour lives in a `requirements.md` beside its code, or in a file under `docs/requirements/`. Behaviour across parts lives in `docs/requirements/`. `(CI: lint-prose)`
- A requirement is one table row: its ID, then one EARS sentence in the present tense. `(CI: lint-prose)`
- Each requirements file declares one prefix of two to four capital letters, and no two files share it. `(CI: lint-prose)`
- An ID is the prefix, a hyphen, and three digits, and it is unique in the repo. `(CI: lint-prose)`
- An ID names one meaning. A requirement whose meaning changes gets a new ID, and a retired ID is not used again.
- Every requirement has a test that cites its ID in the test name, and every cited ID exists. `(CI: lint-prose)`
- A requirement states observable behaviour. It does not restate the shape of the data or the reason of an ADR.
- A pull request that changes behaviour changes the requirements, the tests, and the code together. No proposal, plan, or task file is committed.
