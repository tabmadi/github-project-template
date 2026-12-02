# Updating a project to a newer template

A coding agent follows these steps to bring a project made from this template to a newer commit of it, per [TPL-0000](adr/0000-template-contract.md). The project is the authority over its own files. The update brings the changes of the template and keeps every choice that the project made.

## Before you start

- Work in a clean checkout of the project, on a new branch.
- Read the commit of the input `template` in `flake.lock`. Call it `OLD`.
- Choose the commit to update to. Call it `NEW`. A Renovate pull request already holds it in `flake.lock`.
- Read the `AGENTS.md` of the project, and ADR-0001 for the house style.

## Steps

1. Pin `NEW`, unless the pull request already did: `just template-pin NEW`.
2. Copy the shared files: `just template-sync`. Each file in `template/shared.txt` of `NEW` now matches the template, except the files that the project keeps in `.config/template-keep.txt`. Merge the change of a kept file by hand, as in step 4.
3. Clone the template next to the project, with its full history, and list the other files that changed from `OLD` to `NEW`. Leave out `template/` and the shared files.

   ```bash
   git clone "$(tabkit-template source-url)" template-src
   git -C template-src diff --stat OLD NEW -- . ':!template'
   ```

4. For each changed file, apply the change of the template to the file of the project.
   - Read the diff of the file: `git -C template-src diff OLD NEW -- <path>`.
   - Where the project changed the same lines, keep the intent of the project and add the intent of the template. When the two conflict, stop and ask the owner.
   - A file that the project deleted stays deleted, unless the diff adds a feature that the project needs. Ask the owner when you cannot tell.
   - A new file of the template comes into the project with the names of the project.
5. Apply the changes of a lock file by running its tool, never by a text merge. For `flake.lock`, run `nix flake lock` after you change an input in `flake.nix`.
6. Run `just format` and `just ci`. Fix each failure in the project, and repeat until `just ci` passes.
7. Commit with the title `chore: update to template NEW`, and open a pull request. Its description lists each conflict and how you resolved it.
8. Remove `template-src`.

## Rules

- An update never overwrites a change that the project made on purpose outside the shared files.
- The update is one pull request, and `just ci` passes on it.
- After the update, the input `template` in `flake.lock` names `NEW`.
