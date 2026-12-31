# Changelog

All notable changes to `sinfallas/base-sast-opengrep` are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.2.1] - 2026-12-31

### Added
- Added `rules/terraform/owasp-asvs-terraform.yaml` (`3` clean-room OWASP/ASVS 5.0/CWE rules for Terraform/OpenTofu HCL: unrestricted ingress CIDR, public S3 ACL, unencrypted storage; total `42` rules across `11` packs / `12` languages), plus `example/clean/safe.tf`, `example/vulnerable/vuln.tf`, and `build.sh` assertions.
- Added standalone Docker Hub overview (`DOCKERHUB.md`) and `CHANGELOG.md` following Keep a Changelog format.

## [2.2.0] - 2026-12-16

### Added
- Initial hardened non-root (`10001:10001`), multi-architecture (`linux/amd64`, `linux/arm64`) air-gapped SAST image with SHA-256 verified OpenGrep `v2.2.0` (`LGPL-2.1`) and curated offline OWASP/ASVS 5.0/CWE ruleset (`RULES_MANIFEST.json`).
- Added `docker-bake.hcl`, `build.sh` with trimodal virgin/nominal/degraded lab validation + Trivy `0.76.2` (`HIGH,CRITICAL = 0`) gate, `README.md`, `README.es.md`, and `llms.txt`.
