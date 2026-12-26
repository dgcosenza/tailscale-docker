#!/usr/bin/env bash
set -euo pipefail

/usr/local/bin/tailscale version >/dev/null 2>&1 || exit 1

SOCK=""
if [ -n "${TS_SOCKET:-}" ] && [ -S "${TS_SOCKET}" ]; then
  SOCK="${TS_SOCKET}"
elif [ -S /var/run/tailscale/tailscaled.sock ]; then
  SOCK="/var/run/tailscale/tailscaled.sock"
elif [ -S /tmp/tailscaled.sock ]; then
  SOCK="/tmp/tailscaled.sock"
fi

if [ -n "${SOCK}" ]; then
  /usr/local/bin/tailscale --socket="${SOCK}" version --daemon >/dev/null 2>&1 || exit 1
  exit 0
fi

if [ -r /proc/1/comm ]; then
  case "$(cat /proc/1/comm)" in
    containerboot|tailscaled) exit 1 ;;
  esac
fi
