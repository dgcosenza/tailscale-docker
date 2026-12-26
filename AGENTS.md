# Repository Guidelines

Maintained by **Daniel G. Cosenza from FNX Labs**.

## Scope & Architecture
- Hardened OCI container image (`dgcosenza/tailscale`) published with identical signed digests (`linux/amd64`, `linux/arm64`) to Docker Hub, GHCR, and GitLab Container Registry.
- Builds `tailscale`, `tailscaled`, and `containerboot` from official `tailscale/tailscale` tagged Go source using a SHA-256-verified official Go toolchain (`CGO_ENABLED=0`, `-trimpath`, `-buildvcs=false`, `-tags="ts_kube,ts_package_container"`), then installs only the minimal Debian 13 (`trixie-slim`) runtime dependencies (`ca-certificates`, `iproute2`, `iptables`, `nftables`, `tzdata`) flattened via `FROM scratch` for zero layer waste.
- Supports both kernel TUN networking (`TS_USERSPACE=false` with `CAP_NET_ADMIN` and `/dev/net/tun`) and unprivileged userspace networking (`TS_USERSPACE=true` with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`).

## Non-Negotiable Security & Supply-Chain Rules
- **Zero fixable CVEs:** Both Trivy and Grype (on SPDX SBOM) must report `0` fixable findings of any severity before release. Never weaken or bypass security gates.
- **Image efficiency:** Dive efficiency must remain `>= 95%` (keep rootfs layers lean and waste-free).
- **Cryptographic provenance:** Verify pushed GHCR rootfs layers match the scanned local image; stage by commit tag, Cosign OIDC sign, attach SPDX/CycloneDX SBOMs + SLSA Build L3 provenance, and run `cosign verify` before promoting `:latest` or version tags.
- **Pinned tooling:** Pin all GitHub Actions to full 40-char commit SHAs and verify downloaded release binaries/archives with SHA-256 checksums.
- **Least privilege:** Keep kernel capabilities restricted to `NET_ADMIN` (and `SYS_MODULE` only when needed) for TUN mode, and verify `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true` in CI for userspace mode.

## Local Validation
Run before opening a PR or pushing changes:
```bash
.github/scripts/public-check.sh
hadolint --config .hadolint.yaml Dockerfile
shellcheck -S warning $(git ls-files '*.sh')
zizmor --offline .github/workflows
```

## Public Content & Attribution
- Preserve maintainer attribution (`Daniel G. Cosenza from FNX Labs`), dual MIT packaging / upstream BSD-3-Clause license badges, and the `<!-- versions:start -->` / `<!-- versions:end -->` README markers.
- Never commit secrets, personal emails, private hostnames, or deployment-specific details; `.github/scripts/public-check.sh` is mandatory and blocking.
