# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following third-party open-source software under their respective upstream licenses:

## Upstream Application

- **Tailscale** (`tailscale/tailscale`)
  - Project URL: https://github.com/tailscale/tailscale
  - License: `BSD-3-Clause` (https://github.com/tailscale/tailscale/blob/main/LICENSE)
  - Bundled binaries compiled from official tagged source: `/usr/local/bin/tailscale`, `/usr/local/bin/tailscaled`, `/usr/local/bin/containerboot`
  - Upstream license text included inside the image at `/usr/share/doc/tailscale-notices/TAILSCALE-LICENSE`

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `iproute2`, `iptables`, `nftables`, `tzdata`, and core runtime libraries) and Go module dependencies embedded in the static binaries: Various open-source licenses (`BSD-3-Clause`, `MIT`, `Apache-2.0`, `ISC`, `GPL`, `LGPL`); full package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
