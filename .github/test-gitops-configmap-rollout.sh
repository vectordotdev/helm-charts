#!/usr/bin/env bash
set -euo pipefail

chart=$(cd "$(dirname "$0")/../charts/vector" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp -R "$chart/examples/parent-configmap" "$tmp/parent"
mkdir "$tmp/parent/charts"
cp -R "$chart" "$tmp/parent/charts/vector"
printf 'apiVersion: v2\nname: parent\nversion: 0.1.0\n' > "$tmp/parent/Chart.yaml"

render() {
  local manifest="$tmp/rendered.json" checksum
  helm template test "$tmp/parent" --set-string "vector.role=$role" "$@" | yq -o=json '.' > "$manifest"
  checksum=$(jq -sej '.[] | select(.kind == "ConfigMap" and .metadata.name == "vector-config") | .data["vector.yaml"]' "$manifest" |
    shasum -a 256 | cut -d ' ' -f 1)
  jq -se --arg kind "$kind" --arg checksum "$checksum" '
    .[] | select(.kind == $kind) | .spec.template |
    (.metadata.annotations["example.com/vector-config-checksum"] == $checksum) and
    ([.spec.volumes[] | select(.name == "config") | .projected.sources[].configMap.name] == ["vector-config"])
  ' "$manifest" > /dev/null
  printf '%s\n' "$checksum"
}

while read -r role kind; do
  echo "Checking $role ($kind)"
  render > "$tmp/baseline"
  render | diff "$tmp/baseline" -
  render --namespace other | diff "$tmp/baseline" -
  render --set-string global.vectorConfig.sinks.stdout.encoding.codec=text > "$tmp/changed"
  if cmp -s "$tmp/baseline" "$tmp/changed"; then
    echo "$role checksum did not change after a config edit" >&2
    exit 1
  fi
done <<'ROLES'
Agent DaemonSet
Aggregator StatefulSet
Stateless-Aggregator Deployment
ROLES
