ARG DEBIAN_DISTRO=trixie-slim
ARG OPENGREP_VERSION=2.2.0
ARG OPENGREP_SHA256_AMD64=c5c4eaa125fb86348107e90faedee4fb8dfcd69b02eede3d035a7dd798e73a74
ARG OPENGREP_SHA256_ARM64=135a399a546e555f386dec49fd66ccd4a569245d0e304b0109974c98d97470ca

FROM --platform=$BUILDPLATFORM debian:${DEBIAN_DISTRO} AS opengrep-fetch
ARG TARGETARCH
ARG OPENGREP_VERSION
ARG OPENGREP_SHA256_AMD64
ARG OPENGREP_SHA256_ARM64

SHELL ["/bin/bash", "-o", "pipefail", "-c"]
RUN export DEBIAN_FRONTEND=noninteractive \
    && apt-get update -qq \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /out /tmp/dl \
    && case "${TARGETARCH}" in \
         amd64) ASSET="opengrep_linux_x86"; EXPECTED_SHA="${OPENGREP_SHA256_AMD64}" ;; \
         arm64) ASSET="opengrep_linux_aarch64"; EXPECTED_SHA="${OPENGREP_SHA256_ARM64}" ;; \
         *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
       esac \
    && curl -fsSL --retry 5 --retry-delay 2 \
         "https://github.com/opengrep/opengrep/releases/download/v${OPENGREP_VERSION}/${ASSET}" \
         -o /tmp/dl/opengrep \
    && echo "${EXPECTED_SHA}  /tmp/dl/opengrep" | sha256sum -c - \
    && install -m 0755 /tmp/dl/opengrep /out/opengrep \
    && rm -rf /tmp/dl

FROM debian:${DEBIAN_DISTRO}

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN export DEBIAN_FRONTEND=noninteractive \
    && apt-get update -qq \
    && apt-get -y dist-upgrade \
    && apt-get -y install --no-install-recommends --no-install-suggests \
         ca-certificates git libgmp10 libpcre2-8-0 zlib1g \
    && apt-get -y autoremove --purge \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/* /tmp/*

COPY --from=opengrep-fetch --chmod=0755 /out/opengrep /usr/local/bin/opengrep
COPY rules/ /opt/opengrep-rules/
COPY --chmod=0644 RULES_MANIFEST.json /opt/opengrep-rules-manifest.json

RUN groupadd -g 10001 appgroup \
    && useradd -u 10001 -g appgroup -M -d /home/appuser -s /usr/sbin/nologin appuser \
    && mkdir -p /src /home/appuser \
    && chmod -R a+rX /opt/opengrep-rules \
    && chown 10001:10001 /src /home/appuser

ENV HOME=/tmp \
    OPENGREP_RULES_DIR=/opt/opengrep-rules \
    SEMGREP_SEND_METRICS=off \
    SEMGREP_ENABLE_VERSION_CHECK=0 \
    DO_NOT_TRACK=1

WORKDIR /src

ARG OPENGREP_VERSION
ARG BUILD_DATE=""
LABEL org.opencontainers.image.title="sinfallas/base-sast-opengrep" \
      org.opencontainers.image.authors="Jesus Palencia <sinfallas@gmail.com> (Creado en Tecno Consultores)" \
      org.opencontainers.image.description="Non-root air-gapped multi-language SAST image with OpenGrep ${OPENGREP_VERSION} (LGPL-2.1) and curated offline OWASP/ASVS 5.0/CWE ruleset" \
      org.opencontainers.image.source="https://github.com/tecno-consultores/base-sast-opengrep" \
      org.opencontainers.image.url="https://hub.docker.com/r/sinfallas/base-sast-opengrep" \
      org.opencontainers.image.licenses="GPL-2.0-only" \
      org.opencontainers.image.version="${OPENGREP_VERSION}" \
      org.opencontainers.image.created="${BUILD_DATE}"

USER 10001:10001
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD opengrep --version >/dev/null && test -f /opt/opengrep-rules-manifest.json || exit 1
CMD ["opengrep", "--version"]
