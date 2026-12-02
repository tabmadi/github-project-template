# ADR-0301: Data lifecycle and privacy

- **Status:** Accepted
- **Related:** [ADR-0202](0202-secrets.md)
- **Decides:** Every stored data category has a class and a retention, personal data is tagged in its schema, and erasure is a repeatable mechanism.

## Context

Data that has no stated owner and no stated end stays forever. A request to erase or to export a person's data then depends on someone's memory of where that data lives.

Privacy law gives a person rights over their data, such as access, portability, and erasure. A repo that stores personal data answers those requests, and it answers them the same way each time.

## Decision drivers

1. **Every stored category has an end.** A reader learns how long each kind of data stays, and why.
2. **Personal data can be found by a query, not by memory.** Erasure and export find their targets from the schema.
3. **A request is answered by a mechanism.** The same request gets the same result, and the run leaves a record.

## Considered options

| Option | 1 An end | 2 Found by query | 3 A mechanism | Verdict |
| --- | --- | --- | --- | --- |
| **A class and a retention for each category, a tag in the schema, and erasure as a repeatable job** | **Yes** | **Yes** | **Yes** | **Chosen** *(reasoned)* |
| A privacy document beside the code | Yes | No. The document and the schema drift apart | No | Rejected on drivers 2 and 3 *(reasoned)* |
| A delete script for each request | No | No | No. Each run is new code | Rejected on drivers 1 and 3 *(reasoned)* |

Sources:

- The rights of a data subject: [GDPR, chapter 3](https://gdpr-info.eu/chapter-3/).

## Decision

**Every category of stored data has a class and a retention,** declared in one place that the platform ADR names. A repo that stores no data has nothing to declare.

**Personal data is tagged where its schema is defined,** in the same change that adds the field. The tag moves with the schema. So erasure, export, and redaction find their targets by a query.

**Erasure, export, and retention run as repeatable mechanisms,** not as one-off scripts. Each run leaves a record of what it changed.

**Anonymise or delete is decided for each data class,** never for each request. Some classes, such as an audit trail, can carry a duty to keep that an erasure request does not override.

## Consequences

### Positive

- A request about a person's data has a known answer and a known path.
- A reviewer sees a new personal field in the diff that adds it.

### Negative and Risks

- **A tag can be forgotten.** A check on the schema language holds the tag where one exists. Review holds the rest.

## Rules

- Every stored data category has a declared class and retention period.
- A field with personal data carries a tag where its schema is defined, in the change that adds it.
- Erasure, export, and retention run as repeatable mechanisms that leave a record, never as one-off scripts.
- The choice between anonymise and delete is recorded for each data class, never decided for each request.
