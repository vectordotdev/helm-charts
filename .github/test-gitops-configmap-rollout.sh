#!/usr/bin/env bash
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
parent=$(mktemp -d)
trap 'rm -rf "$parent"' EXIT

mkdir -p "$parent/charts" "$parent/templates"
cp -R "$repo/charts/vector" "$parent/charts/"
cat > "$parent/Chart.yaml" <<'YAML'
apiVersion: v2
name: parent
version: 0.1.0
dependencies:
  - name: vector
    version: '*'
YAML

# Render the documented example so the test and the published snippets use the same inputs.
for file in templates/_vector-config.tpl templates/vector-configmap.yaml values.yaml; do
  awk -v reference="\`$file\`" '
    /^### Rolling Vector when a parent chart changes its ConfigMap$/ { section = 1; next }
    section && /^### / { exit }
    section && index($0, reference) { example = 1 }
    example && /^```/ {
      if (block) exit
      block = 1
      next
    }
    block { print }
  ' "$repo/charts/vector/README.md" > "$parent/$file"
  if [[ ! -s "$parent/$file" ]]; then
    printf 'No README example found for %s\n' "$file" >&2
    exit 1
  fi
done

render_checksum() {
  local rendered config checksum expected mount
  rendered=$(helm template gitops-test "$parent" --set-string "vector.role=$role" "$@") || return 1
  config=$(yq -er 'select(.kind == "ConfigMap" and .metadata.name == "vector-config") | .data["vector.yaml"]' <<< "$rendered") || return 1
  checksum=$(WORKLOAD_KIND="$kind" yq -er '
    select(.kind == strenv(WORKLOAD_KIND)) | .spec.template.metadata.annotations["example.com/vector-config-checksum"]
  ' <<< "$rendered") || return 1
  mount=$(WORKLOAD_KIND="$kind" yq -er '
    select(.kind == strenv(WORKLOAD_KIND)) | .spec.template.spec.volumes[] |
    select(.name == "config") | .projected.sources[].configMap.name
  ' <<< "$rendered") || return 1
  expected=$(printf '%s' "$config" | shasum -a 256 | cut -d ' ' -f 1) || return 1
  if [[ $checksum != "$expected" || $mount != vector-config ]]; then
    printf '%s must mount vector-config and annotate its Pod template with the hash of vector.yaml\n' "$role" >&2
    return 1
  fi
  printf '%s\n' "$checksum"
}

roles=(Agent Aggregator Stateless-Aggregator)
kinds=(DaemonSet StatefulSet Deployment)
for index in "${!roles[@]}"; do
  role=${roles[index]}
  kind=${kinds[index]}
  initial=$(render_checksum --namespace gitops-test)
  repeat=$(render_checksum --namespace gitops-test)
  metadata_only=$(render_checksum --namespace gitops-test-other)
  changed=$(render_checksum --namespace gitops-test --set-string global.vectorConfig.sinks.stdout.encoding.codec=text)
  if [[ $repeat != "$initial" || $metadata_only != "$initial" || $changed == "$initial" ]]; then
    printf '%s should change its checksum only when the ConfigMap data changes\n' "$role" >&2
    exit 1
  fi
  printf '%s (%s) follows ConfigMap data changes\n' "$role" "$kind"
done
