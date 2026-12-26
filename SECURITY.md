# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade`, the latest SHA-256-verified official Go toolchain, and the latest stable tagged `tailscale/tailscale` release compiled from source.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/tailscale-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflows, and published tags. Vulnerabilities in Tailscale itself should also be reported upstream via <https://github.com/tailscale/tailscale/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and compiled Go binaries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Minimal runtime surface:** static Go binaries (`CGO_ENABLED=0`) on flattened `debian:trixie-slim` containing only `ca-certificates`, `iproute2`, `iptables`, `nftables`, and `tzdata`.

## Hardening recommendations

* Pin CI/CD and production references by `@sha256:<digest>`.
* Pass `TS_AUTHKEY` via Docker secrets or `file:/run/secrets/ts_authkey` instead of committing keys to Compose files.
* For kernel TUN mode, use `--cap-drop ALL --cap-add NET_ADMIN --security-opt no-new-privileges:true` with `--device /dev/net/tun:/dev/net/tun` rather than `--privileged`.
* When TUN access is unnecessary, run in userspace mode (`TS_USERSPACE=true`) with `--read-only --cap-drop ALL --security-opt no-new-privileges:true` and tmpfs mounts on `/tmp` and `/var/run/tailscale`.
