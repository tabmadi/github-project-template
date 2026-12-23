# Security Policy

## Introduction

This policy describes how this project handles security. It tells you how to report a vulnerability and what happens after you report it. Our team is committed to the security of the project. We thank the security researchers and users who find and report vulnerabilities.

## Supported Versions

We support only the latest release of the project, which is the latest GitHub release. Before you report a vulnerability, check that you use the latest version.

| Version | Supported |
| --- | --- |
| Latest GitHub Release | :white_check_mark: |
| All Previous Versions | :x: |

## Reporting a Vulnerability

We take the security of the project seriously. If you think you found a security vulnerability, follow these steps.

### How to Report

1. **DO NOT** make the vulnerability public until our team fixes it.
2. We use GitHub Security Advisories for vulnerability reports. Report a vulnerability through [GitHub's private vulnerability reporting feature](https://docs.github.com/en/code-security/security-advisories/guidance-on-reporting-and-writing/privately-reporting-a-security-vulnerability).
3. If you cannot use GitHub Security Advisories, email your findings to [tabmadi@proton.me](mailto:tabmadi@proton.me).

### What to Include

Include this information in your report:

- a description of the vulnerability
- the steps to reproduce the issue
- the possible impact of the vulnerability
- any possible fixes you found
- your name or handle, if you want credit for the discovery

### What to Expect

After you send a vulnerability report, these steps follow:

1. **Acknowledgment**: We confirm that we received your report within 48 hours.
2. **Verification**: Our team checks the vulnerability and its impact.
3. **Updates**: We send you regular updates during our investigation.
4. **Resolution**: When we confirm the vulnerability, we work on a fix. We agree the disclosure timeline with you.

## Disclosure Policy

- The vulnerability stays private until a fix is ready.
- When a fix is ready, we release it as soon as possible.
- After the release, we make the vulnerability public. We also name the reporter, if the reporter wants this.
- Our target is to fix a vulnerability and release the fix within 90 days of the report.

## Security Update Process

We release security updates in these ways:

1. For a critical vulnerability, we release a patch as soon as possible.
2. For a less severe issue, the fix can go into a regular release.
3. The release notes show when a release includes security fixes.
4. We tell users through our regular communication channels.

## Best Practices for Users

To keep your installation secure:

1. Always use the latest version of the project.
2. Apply security patches quickly.
3. Follow the security best practices for your programming language and environment.
4. Check your dependencies for known vulnerabilities at regular intervals.
5. Use correct access controls and authentication mechanisms.
6. Use secure communication protocols, such as HTTPS and SSH.

## Security standing

This repo claims no security bar. A project that must claim one picks a standard that fits what it builds, such as [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/) 5.0 for a web application. It states the standard and the level in an ADR, and it checks the code against them before it makes the claim.

| Area | Where it is decided |
| --- | --- |
| Secrets | [ADR-0202](../docs/adr/0202-secrets.md): no plaintext secret in a commit, and the secret scan of [ADR-0101](../docs/adr/0101-source-control-and-ci.md) on every change |
| Dependencies | [ADR-0102](../docs/adr/0102-dependency-updates.md): Renovate proposes every update, and the CI gate decides |
| Where each rule is enforced | [ADR-0203](../docs/adr/0203-policy-enforcement.md) |
| Reporting a vulnerability | this file |

## Security Contacts

To ask about security or to report a vulnerability, contact:

- Security Email: [tabmadi@proton.me](mailto:tabmadi@proton.me)
- Project Maintainer: [tabmadi@proton.me](mailto:tabmadi@proton.me)

*Replace these with your real contact information.*

## Acknowledgments

We thank these people, who disclosed security vulnerabilities responsibly:

- *This list grows when contributors report security issues*

---

This security policy changes when needed. Last updated: 2026-05-16.
