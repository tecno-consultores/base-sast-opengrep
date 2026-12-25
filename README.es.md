# sinfallas/base-sast-opengrep

> 🌐 **Idioma / Language:** [English (`README.md`)](README.md) | **Español (Espejo 1:1)** | [Agentes IA (`llms.txt`)](llms.txt)

[![Docker Pulls](https://img.shields.io/docker/pulls/sinfallas/base-sast-opengrep?style=flat&logo=docker&color=blue)](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
[![Multi-Arch](https://img.shields.io/badge/Arch-linux%2Famd64%20%7C%20linux%2Farm64-informational)](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
[![License: GPL-2.0-only](https://img.shields.io/badge/License-GPL--2.0--only-blue.svg)](https://github.com/tecno-consultores/base-sast-opengrep/blob/main/LICENSE)
[![QA-11X Rule Zero](https://img.shields.io/badge/QA--11X-Non--Root%20%7C%20Offline--Ready-0db7ed)](https://github.com/tecno-consultores/qa-11x)

## 1. Propósito y Resumen Técnico

`sinfallas/base-sast-opengrep` es una imagen Docker SAST semántica offline dedicada, multiarquitectura (`linux/amd64`, `linux/arm64`) y no-root (`10001:10001`) para el **Estándar QA-11X (Hito 48)**. Incluye:

* **OpenGrep `2.2.0`** (binario ELF nativo Linux verificado por SHA-256 en compilación, licencia **LGPL-2.1**, cero telemetría, cero inicio de sesión SaaS).
* **Conjunto Curado Offline OWASP Top 10 / ASVS 5.0 / CWE Top 25** preinstalado en `/opt/opengrep-rules` (42 reglas limpias 100% open-source sin cláusula Commons Clause), cubriendo **11 packs / 12 lenguajes**: Python, TypeScript/JavaScript, Go, Java, Rust, PHP, C#, Bash, Dockerfile, YAML y Terraform/OpenTofu HCL.

Está diseñada para ejecución estricta sin red (`--network none --read-only --tmpfs /tmp:rw,exec,nosuid,nodev -u "$(id -u):$(id -g)" --cap-drop=ALL --security-opt=no-new-privileges:true`).

## 2. Etiquetas y Arquitecturas Soportadas

| Etiqueta | Motor / SO Base | Arquitecturas | Notas |
| :--- | :--- | :--- | :--- |
| `latest`, `2.2.0` | OpenGrep `2.2.0` (`debian:trixie-slim`) | `linux/amd64`, `linux/arm64` | Runtime SAST actual de QA-11X Ola 5 |

## 3. Variables de Entorno, Permisos y HEALTHCHECK

| Ajuste | Valor por Defecto | Propósito |
| :--- | :--- | :--- |
| `USER` | `10001:10001` (`appuser`) | Ejecución no-root; compatible con `-u "$(id -u):$(id -g)"` |
| `HOME` | `/tmp` | Directorio home escribible bajo sistema de archivos `--read-only` |
| `OPENGREP_RULES_DIR` | `/opt/opengrep-rules` | Ruta del paquete curado offline OWASP/ASVS 5.0/CWE |
| `SEMGREP_SEND_METRICS` | `off` | Desactiva telemetría por defecto |
| `SEMGREP_ENABLE_VERSION_CHECK` | `0` | Desactiva comprobaciones de versión por red |
| `DO_NOT_TRACK` | `1` | Exclusión universal de telemetría |
| `HEALTHCHECK` | `opengrep --version` + `/opt/opengrep-rules-manifest.json` | Intervalo `30s`, timeout `10s`, `3` reintentos |

## 4. Inicio Rápido (`docker run` Escaneo SARIF 2.1.0 Sin Red)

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

## 5. Compilación Local, Validación Trimodal y Auditoría Trivy

```bash
# Previsualizar plan Bake y ejecutar validación IaC del Dockerfile
./build.sh --print
./build.sh --check

# Compilar, validar laboratorio trimodal (virgin vacío + clean 0 FP + vulnerable 10/10 lenguajes) + Trivy
./build.sh --local

# Validar sin sobrescribir etiquetas locales
./build.sh --validate-only

# Verificar compilación y ejecución en linux/arm64
./build.sh --arm64-check
```

## 6. Código Fuente, Autor y Licencia

* **Repositorio GitHub:** [https://github.com/tecno-consultores/base-sast-opengrep](https://github.com/tecno-consultores/base-sast-opengrep)
* **Docker Hub:** [https://hub.docker.com/r/sinfallas/base-sast-opengrep](https://hub.docker.com/r/sinfallas/base-sast-opengrep)
* **QA-11X Blueprints:** [https://github.com/tecno-consultores/qa-11x](https://github.com/tecno-consultores/qa-11x)
* **Autor:** Copyright (C) 2026 Jesus Palencia `<sinfallas@gmail.com>` (Creado en Tecno Consultores)
* **Licencia:** [GNU General Public License v2.0 only (GPL-2.0-only)](https://github.com/tecno-consultores/base-sast-opengrep/blob/main/LICENSE) (empaquetando OpenGrep bajo LGPL-2.1)
