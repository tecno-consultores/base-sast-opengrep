# sinfallas/base-sast-opengrep

[![Docker Pulls](https://img.shields.io/docker/pulls/sinfallas/base-sast-opengrep?style=flat&logo=docker&color=blue)](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
[![Multi-Arch](https://img.shields.io/badge/Arch-linux%2Famd64%20%7C%20linux%2Farm64-informational)](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
[![Non-Root](https://img.shields.io/badge/User-10001%3A10001%20non--root-brightgreen)](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
[![License: GPL-2.0-only](https://img.shields.io/badge/License-GPL--2.0--only-blue.svg)](https://github.com/tecno-consultores/base-sast-opengrep/blob/main/LICENSE)
[![Docs](https://img.shields.io/badge/Docs-EN%20%7C%20ES-0db7ed)](https://docs-11x.tecnoconsultores.net/qa-11x/docker-images/)

A lightweight, non-root, multi-architecture **OpenGrep** static security analysis (SAST) container image with **42 curated offline OWASP Top 10 / ASVS 5.0 / CWE rules** covering 12 languages — zero SaaS account, zero telemetry, and zero Python runtime required.

**Works 100% standalone** on any codebase or CI/CD pipeline (GitHub Code Scanning, GitLab SAST, local pre-commit checks). It is also used as an official SAST image by the [QA-11X](https://docs-11x.tecnoconsultores.net/qa-11x/) ecosystem, though **no QA-11X setup is required**.

---

## Quick Start (Standalone Usage)

### 1. Scan your current project in one command (human-readable output)

```bash
docker run --rm \
  -u "$(id -u):$(id -g)" \
  -v "$(pwd):/src:ro" \
  -w /src \
  sinfallas/base-sast-opengrep:latest \
  opengrep scan --config /opt/opengrep-rules /src
```

### 2. Generate a SARIF 2.1.0 report completely offline (CI / air-gapped mode)

```bash
docker run --rm --restart=no --network none --read-only \
  --cap-drop=ALL --security-opt=no-new-privileges:true \
  --tmpfs /tmp:rw,exec,nosuid,nodev \
  -u "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -v "$(pwd):/src:ro" \
  -w /src \
  sinfallas/base-sast-opengrep:latest \
  opengrep scan --config /opt/opengrep-rules --strict --sarif /src > sast-results.sarif
```

> Want to run your own custom OpenGrep/Semgrep rules instead of (or alongside) the bundled ruleset? Mount your rules directory and pass `--config /path/to/your-rules`.

---

## Supported Tags & Architectures

| Tag | Engine / Base OS | Architectures | Notes |
| :--- | :--- | :--- | :--- |
| `latest`, `2.2.0` | OpenGrep `2.2.0` (`debian:trixie-slim`) | `linux/amd64`, `linux/arm64` | Native ELF binary + 42 offline rules |

---

## What's Included

- **SAST Engine:** Native Linux `opengrep` `2.2.0` binary (LGPL-2.1, verified by SHA-256 at build time, zero telemetry).
- **Curated Offline Ruleset (`/opt/opengrep-rules`):** 42 clean-room open-source OWASP Top 10 / ASVS 5.0 / CWE rules across **11 packs / 12 languages**: Python, JavaScript, TypeScript, Go, Java, Rust, PHP, C#, Bash, Dockerfile, YAML, and Terraform/OpenTofu HCL.
- **Rules Manifest:** `/opt/opengrep-rules-manifest.json` with SHA-256 checksums for every bundled rule file.
- **Container Defaults:** `USER 10001:10001` (`appuser`), `WORKDIR /src`, `HOME=/tmp`, `OPENGREP_RULES_DIR=/opt/opengrep-rules`, telemetry disabled (`SEMGREP_SEND_METRICS=off`, `DO_NOT_TRACK=1`).

---

## Documentation, Source & Support

- **Full Standalone Guide, CI/CD & Compose Recipes:** [English](https://docs-11x.tecnoconsultores.net/qa-11x/docker-images/) · [Español](https://docs-11x.tecnoconsultores.net/es/qa-11x/docker-images/)
- **Docker Troubleshooting (UID/GID, caches & read-only tips):** [docs-11x.tecnoconsultores.net/qa-11x/docker-troubleshooting/](https://docs-11x.tecnoconsultores.net/qa-11x/docker-troubleshooting/)
- **Source Code, Ruleset & Local Build Guide:** [github.com/tecno-consultores/base-sast-opengrep](https://github.com/tecno-consultores/base-sast-opengrep)
- **License:** [GPL-2.0-only](https://github.com/tecno-consultores/base-sast-opengrep/blob/main/LICENSE) (bundling OpenGrep under LGPL-2.1) — Copyright (C) 2026 Jesus Palencia (Tecno Consultores)
