#!/usr/bin/env bash
# Smoke test for dgcosenza/tailscale.
# Verifies offline execution under --network none --read-only --cap-drop ALL:
#   1. tailscale version, tailscaled --version, containerboot binary presence
#      and execution, runtime networking utilities, state/run dirs, and notice.
#   2. Live userspace tailscaled startup, Unix socket readiness, LocalAPI
#      daemon version and status queries, and Docker HEALTHCHECK healthy state.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/tailscale:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-tailscale-smoke-$$}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify tailscale, tailscaled, containerboot, runtime tools, and notices under --network none --read-only --cap-drop ALL"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:size=64m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    CLI_VER="$(/usr/local/bin/tailscale version)"
    echo "$CLI_VER"
    DAEMON_VER="$(/usr/local/bin/tailscaled --version)"
    echo "$DAEMON_VER"

    if [ -n "${EXPECTED_VERSION}" ]; then
      CLEAN_VER="${EXPECTED_VERSION#v}"
      grep -qF "${CLEAN_VER}" <<< "$CLI_VER"
      grep -qF "${CLEAN_VER}" <<< "$DAEMON_VER"
    else
      grep -qE "[0-9]+\.[0-9]+\.[0-9]+" <<< "$CLI_VER"
      grep -qE "[0-9]+\.[0-9]+\.[0-9]+" <<< "$DAEMON_VER"
    fi

    test -x /usr/local/bin/containerboot
    CB_OUT="$(TS_USERSPACE=true TS_DEST_IP=127.0.0.1 /usr/local/bin/containerboot 2>&1 || true)"
    echo "$CB_OUT"
    grep -qF "TS_DEST_IP is not supported with TS_USERSPACE" <<< "$CB_OUT"

    test -d /var/lib/tailscale
    test -d /var/run/tailscale
    test -s /usr/share/doc/tailscale-notices/TAILSCALE-LICENSE
    command -v ip
    command -v iptables
    command -v nft
  '

echo "== 2. Verify userspace tailscaled startup, socket readiness, LocalAPI, and HEALTHCHECK under --network none --read-only --cap-drop ALL"
docker run -d --name "$NAME" \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:size=64m \
  --tmpfs /var/run/tailscale:size=16m \
  --tmpfs /var/lib/tailscale:size=64m \
  --entrypoint /usr/local/bin/tailscaled \
  "$IMAGE" \
  --tun=userspace-networking \
  --state=mem: \
  --statedir=/tmp \
  --socket=/var/run/tailscale/tailscaled.sock \
  --no-logs-no-support >/dev/null

for _ in $(seq 1 30); do
  if docker exec "$NAME" test -S /var/run/tailscale/tailscaled.sock 2>/dev/null; then
    break
  fi
  sleep 1
done
docker exec "$NAME" test -S /var/run/tailscale/tailscaled.sock

DAEMON_CHECK="$(docker exec "$NAME" /usr/local/bin/tailscale --socket=/var/run/tailscale/tailscaled.sock version --daemon)"
echo "$DAEMON_CHECK"
if [ -n "$EXPECTED_VERSION" ]; then
  grep -qF "Daemon: ${EXPECTED_VERSION#v}" <<< "$DAEMON_CHECK"
else
  grep -qE "Daemon: [0-9]+\.[0-9]+\.[0-9]+" <<< "$DAEMON_CHECK"
fi

STATUS_JSON="$(docker exec "$NAME" /usr/local/bin/tailscale --socket=/var/run/tailscale/tailscaled.sock status --json || true)"
grep -qF '"BackendState"' <<< "$STATUS_JSON"

for _ in $(seq 1 35); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then
  docker logs "$NAME" || true
  exit 1
fi
docker exec "$NAME" /usr/local/bin/tailscale-healthcheck

echo "Smoke test passed."
