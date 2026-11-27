# CyberNotebook — Cybersecurity Notes & Labs

A personal archive of cybersecurity notes, hands-on experiments, Hack The Box labs, Linux troubleshooting, and small Python scripts and automations.

> **Purpose:** keep a practical record of what I study, test, and learn. This repository is a working notebook, not a finished software product or a collection of polished tutorials.

## Repository map

| Area | Description |
|---|---|
| `Hack The Box/` | Machine and challenge notes, commands, findings, and proof-of-concept material from HTB labs |
| `Linux-maintenance/Kali/` | Kali Linux setup scripts and practical fixes, including NVIDIA driver and CUDA installation |
| `Linux-maintenance/Parrot OS/` | Parrot OS setup and troubleshooting notes, including NVIDIA/CUDA/Hashcat and HP audio fixes |
| `docs/` | Documentation guidance and reusable write-up templates |
| `utils/` | Small, reusable Python modules shared across scripts and experiments ([details](utils/README.md)) |

## What you will find

- **HTB lab notes:** reconnaissance, enumeration, vulnerability analysis, exploitation, and post-exploitation observations in authorized environments.
- **Proofs of concept:** scripts, commands, and technical details kept alongside the notes when they help explain or reproduce a lab exercise.
- **Python scripts and automation:** small utilities created while learning and experimenting.
- **Linux maintenance:** practical distro-specific setup scripts and focused troubleshooting procedures for Kali Linux and Parrot OS, rather than general-purpose Linux documentation.

The notes are primarily written in Italian and may vary in structure and level of detail. They reflect a learning process and are kept as a useful personal reference; not every entry is intended to be a standalone guide.

## Working principles

When adding or updating material:

1. Keep enough context to understand the lab, scope, assumptions, and prerequisites.
2. Distinguish observed results from hypotheses.
3. Explain relevant reasoning where useful, not just the commands.
4. Preserve lab-specific target addresses, ports, credentials, cookies, and other values when they are part of an HTB exercise and useful to reproduce or understand the PoC.
5. Do not commit real personal credentials, live service tokens, private keys, or secrets belonging to personal or third-party infrastructure. Clearly distinguish simulated or lab-only credentials from real ones.
6. Include dependencies and execution notes when they are relevant to running a script.
7. Clearly identify destructive actions and keep testing within environments for which authorization exists.

See [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md), and the [machine write-up template](docs/templates/MACHINE-WRITEUP.md).

## Responsible use

The exploitation material in this repository is intended for education and authorized security testing. Use it only in Hack The Box, intentionally vulnerable environments, or systems for which you have explicit permission. Do not use these materials to access, disrupt, or damage systems without authorization.

## Language

The repository contains notes primarily written in Italian. Original notes are kept in their original language; English may be used for shared documentation where it is useful.

## Status

This is an evolving personal archive of notes, experiments, and hands-on cybersecurity learning. Its contents may be informal, incomplete, or specific to the lab in which they were created.

---
