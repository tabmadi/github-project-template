# Credential register

This page records where each credential of the project lives. It **never holds a value**. It holds the home of each credential and who can open it, per [ADR-0202](../adr/0202-secrets.md).

**A project fills in the rows.** It adds a row in the same pull request as a new credential.

## Values that a program reads

A program reads its values from the environment, or from a file that git ignores. A CI value is a secret of the forge, such as `RENOVATE_TOKEN`.

## Credentials that no machine reads

| Credential | What it opens | Home |
| --- | --- | --- |
| The owner account of the forge organization | the repo, its ruleset, its secrets, and its members | a password manager that runs outside the project, and offline recovery codes |
