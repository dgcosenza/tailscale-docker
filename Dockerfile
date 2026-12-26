# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG GO_VERSION=1.27.5
ARG GO_SHA256_AMD64=174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91
ARG GO_SHA256_ARM64=6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb
ARG TAILSCALE_VERSION=1.106.7

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/tailscale-docker"

# ---- Stage 1: compile Tailscale from official Go source on Debian 13 -------
FROM ${DEBIAN_BASE} AS golang-builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG GO_VERSION
ARG GO_SHA256_AMD64
ARG GO_SHA256_ARM64
ARG TAILSCALE_VERSION
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

# hadolint ignore=DL3062
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git; \
    rm -rf /var/lib/apt/lists/*; \
    case "${TARGETARCH}" in \
        amd64) GO_SHA="${GO_SHA256_AMD64}" ;; \
        arm64) GO_SHA="${GO_SHA256_ARM64}" ;; \
        *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fsSL --retry 4 --retry-delay 5 \
        "https://go.dev/dl/go${GO_VERSION}.linux-${TARGETARCH}.tar.gz" \
        -o /tmp/go.tar.gz; \
    printf '%s  /tmp/go.tar.gz\n' "${GO_SHA}" | sha256sum -c -; \
    tar -C /usr/local -xzf /tmp/go.tar.gz; \
    rm -f /tmp/go.tar.gz; \
    export PATH="/usr/local/go/bin:${PATH}"; \
    git clone --depth 1 --branch "v${TAILSCALE_VERSION}" https://github.com/tailscale/tailscale.git /src; \
    VERSION_GIT_HASH="$(git rev-parse HEAD)"; \
    VERSION_SHORT_HASH="$(git rev-parse --short=9 HEAD)"; \
    VERSION_SHORT="${TAILSCALE_VERSION}"; \
    VERSION_LONG="${TAILSCALE_VERSION}-t${VERSION_SHORT_HASH}"; \
    GOTOOLCHAIN=local go get \
        golang.org/x/net@v0.65.0 \
        golang.org/x/crypto@v0.62.0 \
        golang.org/x/sys@v0.51.0; \
    LDFLAGS="-s -w -X tailscale.com/version.longStamp=${VERSION_LONG} -X tailscale.com/version.shortStamp=${VERSION_SHORT} -X tailscale.com/version.gitCommitStamp=${VERSION_GIT_HASH}"; \
    install -d /out; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -buildvcs=false -tags="ts_kube,ts_package_container" \
            -ldflags="${LDFLAGS}" \
            -o /out/tailscale ./cmd/tailscale; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -buildvcs=false -tags="ts_kube,ts_package_container" \
            -ldflags="${LDFLAGS}" \
            -o /out/tailscaled ./cmd/tailscaled; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -buildvcs=false -tags="ts_kube,ts_package_container" \
            -ldflags="${LDFLAGS}" \
            -o /out/containerboot ./cmd/containerboot; \
    install -d /opt/notices; \
    install -m 0644 /src/LICENSE /opt/notices/TAILSCALE-LICENSE

# ---- Stage 2: hardened minimal Debian 13 runtime ---------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        iproute2 \
        iptables \
        nftables \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /var/cache/apt/archives/*; \
    install -d -m 0755 /var/lib/tailscale /var/run/tailscale

COPY --from=golang-builder /out/tailscale /usr/local/bin/tailscale
COPY --from=golang-builder /out/tailscaled /usr/local/bin/tailscaled
COPY --from=golang-builder /out/containerboot /usr/local/bin/containerboot
COPY --from=golang-builder /opt/notices/ /usr/share/doc/tailscale-notices/
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/tailscale-healthcheck

RUN set -eux; \
    /usr/local/bin/tailscale version; \
    /usr/local/bin/tailscaled --version; \
    test -x /usr/local/bin/containerboot

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG TAILSCALE_VERSION
ARG GO_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

VOLUME ["/var/lib/tailscale"]

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/tailscale-healthcheck"]

ENTRYPOINT ["/usr/local/bin/containerboot"]

LABEL org.opencontainers.image.title="Tailscale Mesh VPN (Debian 13)" \
      org.opencontainers.image.description="Hardened, source-built multi-arch Tailscale mesh VPN container (tailscale, tailscaled, containerboot) on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/tailscale" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${TAILSCALE_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.tailscale.upstream_version="${TAILSCALE_VERSION}" \
      io.github.dgcosenza.tailscale.go_version="${GO_VERSION}"
