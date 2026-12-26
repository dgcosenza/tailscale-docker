# Changelog

All notable changes to `dgcosenza/tailscale` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [1.106.7] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, source-built multi-arch (`linux/amd64`, `linux/arm64`) Tailscale (`1.106.7`) image (`tailscale`, `tailscaled`, and `containerboot`) on flattened Debian 13 (`trixie-slim`).
- Compiled all three static Go binaries (`CGO_ENABLED=0`, `-trimpath`, `-tags="ts_kube,ts_package_container"`) using a SHA-256-verified official Go toolchain with patched Go module dependencies and minimal runtime networking utilities (`ca-certificates`, `iproute2`, `iptables`, `nftables`, `tzdata`).
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
