# Security Policy

## Scope and authorized use

This repository contains educational notes and code for controlled security labs, including Hack The Box. The material is not intended for unauthorized access, persistence, disruption, data extraction, or testing against third-party systems.

Only run the code against targets you own or are explicitly authorized to assess.

## Reporting a vulnerability in this repository

If you discover a security issue in the repository itself (for example, an accidentally committed credential or unsafe behavior), please do not publish the sensitive details in a public issue.

Contact the repository maintainer privately through the contact method listed on the GitHub profile. Include:

- A concise description of the issue
- The affected file or commit
- Reproduction steps that do not expose third-party data
- Suggested mitigation, if known

## Secret handling

Do not commit real or active secrets, including personal or production passwords, access tokens, private keys, session cookies, cloud credentials, VPN configuration, or sensitive personal/network information.

If a real secret is exposed, revoke or rotate it immediately. Removing it from the latest commit is not sufficient: assume it may remain in Git history, forks, caches, or logs.

## Lab-specific information and credentials

Write-ups may retain lab-specific IP addresses, usernames, passwords, and other technical values when they are necessary to explain the attack path, demonstrate the steps performed, or make an authorized lab walkthrough understandable and reproducible.

This exception applies only to isolated lab targets (such as Hack The Box machines) and intentionally created, disposable test accounts or credentials.

- Do not include personal, production, or third-party credentials.
- Do not include credentials that provide access beyond the intended lab environment.
- Do not reuse lab credentials against real systems or other environments.
- Treat API keys, access tokens, private keys, and session cookies as secrets; do not publish them unless they are demonstrably disposable, restricted to the lab, and no longer valid outside it.
- If a value may still be active or its scope is uncertain, remove it and revoke or rotate it before publishing.

## Safe defaults

Scripts should use configurable targets, explicit scope, connection timeouts, and certificate verification by default. Destructive operations must be clearly identified and require deliberate operator action.
