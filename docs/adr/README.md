# Architecture Decision Records

Each ADR has a one-sentence **Decides** line and ends with a flat **Rules** section. This table lists the Decides line of every ADR.

| ADR | Decides |
| --- | --- |
| [0000](0000-foundations.md) | What this repo is, the recipe contract, the shape of an ADR and how it compares options, and the license |
| [0001](0001-documentation-conventions.md) | The house style for every text in the repo: Simple English on the ASD-STE100 model |
| [0002](0002-tool-adoption.md) | Exit cost sorts every tool into three tiers, each tier owes a fixed depth of recorded comparison, and one register lists every tool |
| [0100](0100-toolchain.md) | Nix with flakes pins every tool and runs every check through tabkit, with the tools on `nixpkgs-unstable` and NixOS machines on stable NixOS |
| [0101](0101-source-control-and-ci.md) | The git hooks, commit checks, secret scan, issue conventions, labels, and CI gate |
| [0102](0102-dependency-updates.md) | Renovate proposes every update to `flake.lock`, the language lock files, and the GitHub Actions, and the CI gate decides |
| [0103](0103-tasks.md) | `just` runs every task, and the recipe names `setup`, `format`, `lint`, `test`, `check`, and `ci` are a contract |
| [0104](0104-formatters-and-linters.md) | One formatter for each tracked file type, each with a check, and every tool config in `.config/` |
| [0105](0105-editor.md) | Zed is the supported editor, with committed project settings, and no check depends on an editor |
| [0112](0112-release-and-versioning.md) | A repo that releases has one CalVer line derived from Conventional Commits, and SemVer is kept for anything published for an outside party to pin |
| [0202](0202-secrets.md) | No plaintext secret enters a commit, a register holds the home of each credential, and every key of a person has an offline backup |
| [0203](0203-policy-enforcement.md) | Each rule is enforced at the earliest layer that its party cannot bypass, one layer for each class, and review holds the rest |
| [0301](0301-data-lifecycle-privacy.md) | Every stored data category has a class and a retention, personal data is tagged in its schema, and erasure is a repeatable mechanism |
| [0602](0602-behaviour-requirements.md) | What the code does is a list of EARS requirements with IDs, a test cites each ID, and tabkit checks the trace |
| [0701](0701-product-design-and-discovery.md) | Product research is dated evidence with its sources, and it binds nothing until an ADR cites it |

A new ADR starts from [`_template.md`](_template.md).
