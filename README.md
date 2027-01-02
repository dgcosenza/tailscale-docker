# Tailscale for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/tailscale-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/tailscale-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/tailscale-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/tailscale-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/tailscale-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/tailscale-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/tailscale-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/tailscale-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/tailscale-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/tailscale-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/tailscale-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/tailscale-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18811/badge)](https://www.bestpractices.dev/projects/18811)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftailscale%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftailscale%2Fsupply-chain.json)](https://github.com/dgcosenza/tailscale-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftailscale%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/tailscale-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/tailscale-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/tailscale-docker?label=version&logo=github)](https://github.com/dgcosenza/tailscale-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/tailscale-docker?label=released&logo=github)](https://github.com/dgcosenza/tailscale-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/tailscale-docker?logo=github)](https://github.com/dgcosenza/tailscale-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/tailscale?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/tailscale)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/tailscale/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/tailscale)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/pkgs/container/tailscale)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/tailscale-docker/blob/main/LICENSE)
[![Upstream License: BSD-3-Clause](https://img.shields.io/badge/upstream-BSD--3--Clause-green?logo=opensourceinitiative&logoColor=white)](https://github.com/tailscale/tailscale/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/tailscale-docker?logo=github)](https://github.com/dgcosenza/tailscale-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Networking, DNS & VPN):** Zero-config WireGuard mesh VPN client, subnet router, and exit node container for securely connecting Docker stacks and remote servers over Tailscale or Headscale.

A hardened, source-built, multi-arch **Debian 13 (`trixie-slim`)** container image of [Tailscale](https://github.com/tailscale/tailscale) (`tailscale`, `tailscaled`, and `containerboot`) for WireGuard-based mesh VPN connectivity, subnet routing, exit nodes, and sidecar proxies. Compiled natively from official tagged Go source with a SHA-256-verified official Go toolchain and flattened onto a minimal Debian 13 runtime. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/tailscale`](https://hub.docker.com/r/dgcosenza/tailscale)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/tailscale`](https://github.com/dgcosenza/tailscale-docker/pkgs/container/tailscale) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/tailscale`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/tailscale-docker`](https://github.com/dgcosenza/tailscale-docker)
- **Upstream Application:** [`tailscale/tailscale`](https://github.com/tailscale/tailscale) (`BSD-3-Clause`)

---

## Overview

`dgcosenza/tailscale` builds official tagged releases of `tailscale/tailscale` (`./cmd/tailscale`, `./cmd/tailscaled`, and `./cmd/containerboot`) from source with `CGO_ENABLED=0`, `-trimpath`, and upstream version stamps (`tailscale.com/version.{longStamp,shortStamp,gitCommitStamp}`) for `linux/amd64` and `linux/arm64`, then installs them into a flattened Debian 13 (`trixie-slim`) rootfs:

- **Drop-in `containerboot` entrypoint:** Uses `/usr/local/bin/containerboot` as `ENTRYPOINT` for full compatibility with official Tailscale container environment variables (`TS_AUTHKEY`, `TS_STATE_DIR`, `TS_USERSPACE`, `TS_ROUTES`, `TS_EXTRA_ARGS`, `TS_SOCKS5_SERVER`, `TS_OUTBOUND_HTTP_PROXY_LISTEN`, `TS_SERVE_CONFIG`, and Kubernetes secrets).
- **Kernel TUN and userspace networking:** Supports high-performance kernel TUN mode (`TS_USERSPACE=false` with `CAP_NET_ADMIN` and `/dev/net/tun`, backed by `iproute2`, `iptables`, and `nftables`) as well as zero-capability userspace networking (`TS_USERSPACE=true`, verified under `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true`).
- **Minimal runtime surface:** Build compilers, `git`, `curl`, and source trees stay in Stage 1; the flattened final stage ships only `ca-certificates`, `iproute2`, `iptables`, `nftables`, `tzdata`, the three static Tailscale binaries, the healthcheck script, and upstream license notices.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Tailscale | `1.106.7` |
| Go Toolchain | `1.27.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 63.4 MB, arm64: 61.5 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/tailscale@sha256:43656d49cabe6ac9797534dfa0ae99a3dd5a37365efcd72426a610fe9a57c2c0` |
| GHCR mirror | `ghcr.io/dgcosenza/tailscale@sha256:43656d49cabe6ac9797534dfa0ae99a3dd5a37365efcd72426a610fe9a57c2c0` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/tailscale@sha256:43656d49cabe6ac9797534dfa0ae99a3dd5a37365efcd72426a610fe9a57c2c0` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (20 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-137717`, `CVE-2026-144713`, `CVE-2026-144715`, `CVE-2026-146838`, `CVE-2026-154739` (+10 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/tailscale`), **GHCR** (`ghcr.io/dgcosenza/tailscale`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/tailscale`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/tailscale-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `1.106.7-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `1.106.7`) | Moving | Latest Debian 13 rebuild of that Tailscale release. |
| `latest` | Moving | Latest verified Tailscale build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/tailscale:1.106.7@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/tailscale:1.106.7@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/tailscale:1.106.7@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`tailscale version`, `tailscaled --version`, `containerboot` execution, userspace `tailscaled` socket readiness, LocalAPI queries, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`tailscale version`, `tailscaled --version`, `containerboot` execution, userspace `tailscaled` socket readiness, LocalAPI queries, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Kernel TUN Mode (Subnet Router / Full Mesh Node)

```bash
docker run -d --name tailscale --hostname tailscale-node --restart unless-stopped \
  --cap-drop ALL --cap-add NET_ADMIN --cap-add SYS_MODULE \
  --security-opt no-new-privileges:true \
  --device /dev/net/tun:/dev/net/tun \
  -e TS_AUTHKEY="file:/run/secrets/ts_authkey" \
  -e TS_STATE_DIR="/var/lib/tailscale" \
  -e TS_USERSPACE="false" \
  -e TS_ROUTES="198.51.100.0/24" \
  -v tailscale_state:/var/lib/tailscale \
  -v "$(pwd)/ts_authkey:/run/secrets/ts_authkey:ro" \
  dgcosenza/tailscale:latest
```

### Unprivileged Userspace Mode (Zero Capabilities + Read-Only Rootfs)

```bash
docker run -d --name tailscale-userspace --hostname tailscale-userspace --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:size=64m \
  --tmpfs /var/run/tailscale:size=16m \
  -e TS_AUTHKEY="file:/run/secrets/ts_authkey" \
  -e TS_STATE_DIR="/var/lib/tailscale" \
  -e TS_USERSPACE="true" \
  -e TS_SOCKS5_SERVER="127.0.0.1:1055" \
  -e TS_OUTBOUND_HTTP_PROXY_LISTEN="127.0.0.1:1056" \
  -v tailscale_userspace_state:/var/lib/tailscale \
  -v "$(pwd)/ts_authkey:/run/secrets/ts_authkey:ro" \
  dgcosenza/tailscale:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/tailscale-docker/blob/main/docker-compose.example.yml) for hardened kernel TUN and userspace Compose services:

```bash
docker compose -f docker-compose.example.yml up -d
# or userspace networking mode:
docker compose -f docker-compose.example.yml --profile userspace up -d tailscale-userspace
```

---

## Configuration

### Paths & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/var/lib/tailscale` | `VOLUME` | Persistent state directory (`TS_STATE_DIR=/var/lib/tailscale`) |
| `/var/run/tailscale` | Pre-created dir | Default LocalAPI Unix socket directory (`/var/run/tailscale/tailscaled.sock`) |
| `TS_AUTHKEY` | *(empty)* | Reusable or ephemeral auth key (supports `file:/path/to/key`) |
| `TS_STATE_DIR` | *(ephemeral `mem:` if unset)* | Persistent state directory for `tailscaled` |
| `TS_USERSPACE` | `true` | Run userspace networking (`true`) or kernel TUN (`false`, requires `NET_ADMIN` and `/dev/net/tun`) |
| `TS_ROUTES` | *(unset)* | Comma-separated CIDR subnets to advertise (e.g. `198.51.100.0/24`) |
| `TS_EXTRA_ARGS` | *(empty)* | Additional flags passed to `tailscale up` (e.g. `--advertise-exit-node`) |
| `TS_TAILSCALED_EXTRA_ARGS` | *(empty)* | Additional flags passed to `tailscaled` |
| `TS_SOCKET` | `/tmp/tailscaled.sock` | Path to the `tailscaled` LocalAPI Unix socket (symlinked to `/var/run/tailscale/tailscaled.sock` by `containerboot`) |
| `TS_SOCKS5_SERVER` | *(empty)* | Optional SOCKS5 outbound proxy listen address (e.g. `127.0.0.1:1055`) |
| `TS_OUTBOUND_HTTP_PROXY_LISTEN` | *(empty)* | Optional HTTP outbound proxy listen address (e.g. `127.0.0.1:1056`) |
| `TS_ACCEPT_DNS` | `false` | Set `true` to accept MagicDNS settings from the control server |
| `TS_AUTH_ONCE` | `false` | Set `true` to run `tailscale up` only when not already authenticated |
| `TZ` | `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/tailscale-healthcheck"]
```

`/usr/local/bin/tailscale-healthcheck` verifies `tailscale version` and queries the live `tailscaled` LocalAPI Unix socket (`tailscale --socket=<sock> version --daemon`) across `TS_SOCKET`, `/var/run/tailscale/tailscaled.sock`, and `/tmp/tailscaled.sock`. When `containerboot` or `tailscaled` is PID 1, the check fails until the daemon socket is ready and responding.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/tailscale-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/tailscale:latest

gh attestation verify oci://ghcr.io/dgcosenza/tailscale:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/tailscale-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/tailscale-docker.git
cd tailscale-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/tailscale:local \
  .

./tests/smoke.sh dgcosenza/tailscale:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/tailscale-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Tailscale (`BSD-3-Clause`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/tailscale-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Tailscale upstream license](https://github.com/tailscale/tailscale/blob/main/LICENSE).
