# ADR numbers

This register gives each ADR number from `0000` to `0999` one topic, in every repo that uses the convention of [ADR-0000](../adr/0000-foundations.md). A reader moves between repos and finds the same topic under the same number.

- A number in this register has one slug and one topic. A repo that writes an ADR on that topic uses that number and that slug.
- A repo writes an ADR only for the topics it has. A number that a repo does not use stays free in that repo, and no other topic takes it.
- A slug of `*` means any slug: the language ADR names its language.
- A number from `1000` up is local. Each repo gives it a topic of its own, and the register does not list it.
- A local number is 1000 plus the block of its layer, so a local data decision is `13xx`.
- A new topic that more than one repo can share gets a row here first, with the next free number in its block.

## Foundations

| Number | Slug | Topic |
| --- | --- | --- |
| 0000 | foundations | What the repo is, the shape of an ADR, the recipe contract, and the license |
| 0001 | documentation-conventions | The house style for every text |
| 0002 | tool-adoption | The tiers of a tool by exit cost, and the tool register |
| 0003 | naming-and-identifiers | The names and identifiers of resources |
| 0004 | periodic-review | The review of the whole repo, in fixed stages |

## Toolchain and delivery

| Number | Slug | Topic |
| --- | --- | --- |
| 0100 | toolchain | The environment that pins every tool |
| 0101 | source-control-and-ci | The git hooks, commit checks, secret scan, issues, labels, and CI gate |
| 0102 | dependency-updates | How the locks and pins are updated |
| 0103 | tasks | The task runner and the recipe contract |
| 0104 | formatters-and-linters | The formatter and the linter of each file type |
| 0105 | editor | The supported editor |
| 0110 | * | The language of the repo and its tools |
| 0111 | monorepo | The layout and build of a monorepo |
| 0112 | release-and-versioning | The version line, the release, and the changelog |
| 0113 | supply-chain-security | The provenance of what the repo builds and runs |
| 0114 | image-registry | Where built images live |
| 0115 | work-tracking | Where the work of the repo is tracked |
| 0116 | forge-and-pipelines | The forge and its pipelines |
| 0117 | updates-and-setup-modes | The classes of update and the setup modes |

## Infrastructure

| Number | Slug | Topic |
| --- | --- | --- |
| 0200 | cluster-topology | The clusters and where they are hosted |
| 0201 | gitops | How a desired state reaches an environment |
| 0202 | secrets | Secrets, the credential register, and key backups |
| 0203 | policy-enforcement | Which layer enforces which class of rule |
| 0204 | resource-management | Requests, limits, quotas, and scheduling |
| 0205 | environment-parity | How the environments match each other |
| 0206 | cluster-networking | The network of a cluster |
| 0207 | cluster-storage | Storage and backups of a cluster |
| 0208 | hypervisor-host | The host that runs the virtual machines |
| 0209 | site-egress-proxy | The proxy that a site uses to reach the outside |
| 0210 | nix-cache-and-site-ca | The binary cache and the certificate authority of a site |
| 0211 | self-hosted-mode | One machine of your own, with no orchestrator |
| 0212 | delivery | How an app without a cluster reaches its host |
| 0213 | deploy-strategy | How the pods of a new version replace the old ones |

## Application platform

| Number | Slug | Topic |
| --- | --- | --- |
| 0300 | data | The data store and its migrations |
| 0301 | data-lifecycle-privacy | Data classes, retention, and the rights of a data subject |
| 0302 | temporal | Durable execution of workflows |
| 0303 | api-contracts-and-lifecycle | API contracts, code generation, and versions |
| 0304 | identity-and-authorization | Who a caller is, and what a caller may do |
| 0305 | edge-auth-and-traffic-policy | Authentication and traffic rules at the edge |
| 0306 | trust-tiers-and-urls | Trust tiers and the structure of URLs |
| 0307 | outbound-email | Email that the system sends |
| 0308 | web-framework | The web framework of an app and its scope |

## Interfaces

| Number | Slug | Topic |
| --- | --- | --- |
| 0400 | frontend | The frontend stack and its conventions |
| 0401 | internal-admin | The internal admin tool |
| 0402 | desk | The app for planning and time over the forge's issues |

## Observability

| Number | Slug | Topic |
| --- | --- | --- |
| 0500 | observability | Logs, metrics, and traces |
| 0501 | operator-uis-and-dashboards | The UIs of operators and the dashboards |
| 0502 | alerting-and-on-call | Alerts and the on-call rota |
| 0503 | error-tracking | How errors are collected |

## Development loop

| Number | Slug | Topic |
| --- | --- | --- |
| 0600 | local-development-loop | The local loop of a developer |
| 0601 | testing-strategy | The layers of tests |
| 0602 | behaviour-requirements | What the code does, as requirements with IDs |

## Product

| Number | Slug | Topic |
| --- | --- | --- |
| 0700 | analytics | Marketing and product analytics |
| 0701 | product-design-and-discovery | Product design, and research as evidence |

## Agents

| Number | Slug | Topic |
| --- | --- | --- |
| 0800 | agent-workflow | How coding agents and the owner share the work: the board, the session, and the mode of each outward action |
