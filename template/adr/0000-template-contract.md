# TPL-0000: Template contract

- **Status:** Accepted
- **Decides:** Which files are the template and which are the project, how a project is made and updated, and what the template may hold.

## Context

A project made from this template copies its files. So every sentence in a copied file must stay true in the project. A sentence that names the template or another repo turns false in the copy.

A copy also ages. The template gets fixes and new rules after the copy, and a project that never hears of them drifts. A project needs to know which version it came from, and to take a later change as a change it can review.

This repo is the language-agnostic base of the [templates](https://github.com/tabmadi/templates) set. Every other template in the set starts from it.

## Decision drivers

1. **No second tool.** A project is made and updated with the tools that the repo already has.
2. **No link back in the text.** A project owns its files. No document of the project names the template.
3. **Two paths.** A project can start from the command line and from the template button of GitHub.
4. **Template files stay out.** A file that only the template needs never reaches a project.
5. **Later changes reach a project.** A project knows the template version it came from, and a machine shows what changed since.

## Considered options

| Option | 1 No second tool | 2 No link in text | 3 Two paths | 4 Template files stay out | 5 Later changes | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| The GitHub template button alone | Yes | Yes | One path | No. It copies every file | No | Rejected on drivers 3, 4, and 5 |
| cookiecutter | Needs Python | Yes | One path | Yes | No. It copies once | Rejected on drivers 1, 3, and 5 |
| Copier | Needs Python and a second tool manager | Yes | One path | Yes | Yes, by a merge of two renders | Rejected on drivers 1 and 3 |
| `nix flake new`, with a version file and an update guide for an agent | Yes | Yes | Yes | Yes | Partly. Nothing checks the files, and nothing proposes an update | Rejected on driver 5 |
| **`nix flake new` and `just init`, with the template pinned as a flake input that is not a flake, a drift check, and a sync recipe** | **Yes** | **Yes. Only `flake.nix` and `flake.lock` name the source** | **Yes** | **Yes. `template/` is filtered out, and `just init` removes it** | **Yes. Renovate proposes each new version, and the check lists the drift** | **Chosen** |

Sources:

- Copier updates a project from a later template version, and cookiecutter copies once: [Copier, comparisons](https://copier.readthedocs.io/en/stable/comparisons/).
- [nix flake new](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-flake-new), and an input that is not a flake: [flake inputs](https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-flake#flake-inputs).

## Decision

### Two scopes

| Scope | Holds | In a project |
| --- | --- | --- |
| Project | Every file outside `template/`, written in the voice of the project | Copied |
| Template | The `template/` folder: this ADR, the agent hints, the shared-file list, the update guide, and the template checks and outputs | Not copied |

`flake.nix` loads `template/scope.nix` when it exists. That file imports the template module of tabkit and sets its description and welcome text. The module adds the template checks and the `templates` output. A project has no `template/` folder, so it adds nothing.

### Making a project

`nix flake new -t github:tabmadi/github-project-template <dir>` copies the project scope. Its welcome text lists the first steps, and the first step is `just template-pin` with the commit of the copy.

GitHub's template button copies every file, `template/` included. In that copy, `just init` finds the template commit whose tree matches the first commit, and pins it. It then prints the same first steps and removes `template/`.

### Taking a later change

`flake.nix` has an input named `template`, which is not a flake. `flake.lock` pins it to one commit of the template. That commit is the version of the template that the project is on.

`template/shared.txt` lists the files that a project keeps identical to the template. A project reads the list from the pinned input, never from a copy of its own.

| Recipe | Does |
| --- | --- |
| `just template-pin <rev>` | Pins the `template` input to one commit |
| `just template-drift` | Lists each shared file that differs from the pinned commit |
| `just template-sync` | Copies each shared file that differs from the pinned commit |

Renovate proposes each new commit of the template as an update of `flake.lock`, per ADR-0102. A change outside the shared files follows `template/UPDATE.md` of the pinned commit, and keeps every choice that the project made.

### What this template holds

Nothing here is specific to one language or one project. Its project ADRs are listed in [the ADR index](../../docs/adr/README.md).

## Consequences

A lesson from a project enters the template as a rule with its own reason. It never names the project.

The root `README.md` describes the template. A new project rewrites it, and the welcome text says so.

A project that pins the template fetches it once into the Nix store, and the drift check reads it from there.

## Rules

- Every file that a project must not inherit lives in `template/`.
- A copied file holds no history of the template: no date of a check, no log, and no changelog. Git holds that history, and a project never copies git.
- A file outside `template/` never links into it. `(CI: lint-scope)`
- A project doc never names another repo or speaks as the template. `(CI: lint-scope)`
- Nothing in the project scope is specific to one language or one project.
- A change to a shared project ADR goes to every template of the same size in one pass.
- `template/shared.txt` lists every file that a project keeps identical to the template.
- A project pins the template as the input `template` of `flake.nix`, and `flake.lock` holds the commit.
- A project takes a change of a shared file with `just template-sync`, and any other change with `template/UPDATE.md`.
