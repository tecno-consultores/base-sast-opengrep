# sinfallas/base-sast-opengrep

> 🌐 **Language / Idioma:** **English (Canonical)** | [Español (`README.es.md`)](README.es.md) | [AI Agents (`llms.txt`)](llms.txt)

[![Docker Pulls](https://img.shields.io/docker/pulls/sinfallas/base-sast-opengrep?style=flat&logo=docker&color=blue)](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
[![Multi-Arch](https://img.shields.io/badge/Arch-linux%2Famd64%20%7C%20linux%2Farm64-informational)](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
[![License: GPL-2.0-only](https://img.shields.io/badge/License-GPL--2.0--only-blue.svg)](https://github.com/tecno-consultores/base-sast-opengrep/blob/main/LICENSE)
[![QA-11X Rule Zero](https://img.shields.io/badge/QA--11X-Non--Root%20%7C%20Offline--Ready-0db7ed)](https://github.com/tecno-consultores/qa-11x)

## 1. Purpose and Technical Summary

`sinfallas/base-sast-opengrep` is a dedicated multi-architecture (`linux/amd64`, `linux/arm64`), non-root (`10001:10001`) offline semantic SAST Docker image for **Standard QA-11X (Milestone 48)**. It bundles:

* **OpenGrep `2.2.0`** (native Linux ELF binary verified by SHA-256 at build time, **LGPL-2.1**, zero telemetry, zero SaaS login).
* **Curated Offline OWASP Top 10 / ASVS 5.0 / CWE Top 25 Ruleset** pre-installed under `/opt/opengrep-rules` (42 clean-room open-source rules with zero Commons Clause encumbrance), covering **11 rule packs / 12 languages**: Python, TypeScript/JavaScript, Go, Java, Rust, PHP, C#, Bash, Dockerfile, YAML, and Terraform/OpenTofu HCL.

It is designed for strict air-gapped execution (`--network none --read-only --tmpfs /tmp:rw,exec,nosuid,nodev -u "$(id -u):$(id -g)" --cap-drop=ALL --security-opt=no-new-privileges:true`).

## 2. Supported Tags and Architectures

| Tag | Engine / Base OS | Architectures | Notes |
| :--- | :--- | :--- | :--- |
| `latest`, `2.2.0` | OpenGrep `2.2.0` (`debian:trixie-slim`) | `linux/amd64`, `linux/arm64` | Current QA-11X Wave 5 SAST runtime |

## 3. Environment Variables, Permissions, and HEALTHCHECK

| Setting | Default Value | Purpose |
| :--- | :--- | :--- |
| `USER` | `10001:10001` (`appuser`) | Non-root execution; compatible with `-u "$(id -u):$(id -g)"` |
| `HOME` | `/tmp` | Writable home under `--read-only` root filesystem |
| `OPENGREP_RULES_DIR` | `/opt/opengrep-rules` | Bundled offline OWASP/ASVS 5.0/CWE ruleset path |
| `SEMGREP_SEND_METRICS` | `off` | Disables telemetry by default |
| `SEMGREP_ENABLE_VERSION_CHECK` | `0` | Disables outbound version checks |
| `DO_NOT_TRACK` | `1` | Universal telemetry opt-out |
| `HEALTHCHECK` | `opengrep --version` + `/opt/opengrep-rules-manifest.json` | Interval `30s`, timeout `10s`, retries `3` |

## 4. Quickstart (`docker run` Air-Gapped SARIF 2.1.0 Scan)

```bash
docker run --rm --restart=no --network none --read-only \
  --cap-drop=ALL --security-opt=no-new-privileges:true \
  --tmpfs /tmp:rw,exec,nosuid,nodev \
  -u "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -v "$(pwd):/src:ro" \
  -w /src \
  sinfallas/base-sast-opengrep:2.2.0 \
  opengrep scan \
    --config /opt/opengrep-rules \
    --strict \
    --sarif \
    /src
```

## 5. Local Build, Validation, and Trivy Audit

```bash
# Preview resolved Bake plan and run Dockerfile IaC check
./build.sh --print
./build.sh --check

# Build, validate rules/ + clean (0 FP) + vulnerable (10/10 langs) + Trivy on host arch
./build.sh --local

# Validate without overwriting local tags
./build.sh --validate-only

# Verify linux/arm64 build and execution
./build.sh --arm64-check
```

## 6. Source Code, Author, and License

* **GitHub Repository:** [https://github.com/tecno-consultores/base-sast-opengrep](https://github.com/tecno-consultores/base-sast-opengrep)
* **Docker Hub:** [https://hub.docker.com/r/sinfallas/base-sast-opengrep](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
* **QA-11X Blueprints:** [https://github.com/tecno-consultores/qa-11x](https://github.com/tecno-consultores/qa-11x)
* **Author:** Copyright (C) 2026 Jesus Palencia `<sinfallas@gmail.com>` (Creado en Tecno Consultores)
* **License:** [GNU General Public License v2.0 only (GPL-2.0-only)](https://github.com/tecno-consultores/base-sast-opengrep/blob/main/LICENSE) (bundling OpenGrep under LGPL-2.1)
