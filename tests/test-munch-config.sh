#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Checking JSON syntax..."
python3 -m json.tool config/kernel-sources.json >/dev/null
python3 - <<'PY'
import json
data = json.load(open("config/kernel-sources.json", encoding="utf-8"))
assert set(data.keys()) == {"e404-4.19", "e404-4.19-bpf", "noroi-4.19"}, list(data.keys())
assert data["e404-4.19"]["repo"] == "DeadlyShroud/xiaomi_sm8250_kernel_e404_fork"
assert data["e404-4.19"]["default_ref"] == "stable-beta"
assert data["e404-4.19-bpf"]["repo"] == "DeadlyShroud/xiaomi_sm8250_kernel_e404"
assert data["e404-4.19-bpf"]["default_ref"] == "staging-bpf"
assert data["noroi-4.19"]["repo"] == "DeadlyShroud/kernel_sm8250"
assert data["noroi-4.19"]["default_ref"] == "stable"
print("  OK: config/kernel-sources.json targets e404-4.19, e404-4.19-bpf, and noroi-4.19")
PY

echo "==> Checking shell syntax..."
bash -n ak3/anykernel.sh
bash -n tests/test-munch-config.sh
echo "  OK: shell syntax valid"

echo "==> Checking config/munch.env..."
# shellcheck source=/dev/null
source config/munch.env
for v in SOURCE_PRESET_DEFAULT SOURCE_REPO_DEFAULT SOURCE_REF_DEFAULT NEUTRON_CLANG_URL KERNELPATCH_REPO KERNELPATCH_SHA KERNELPATCH_ABI; do
  [[ -n "${!v:-}" ]] || { echo "FAIL: missing $v"; exit 1; }
done
echo "  OK: config/munch.env valid"

echo "==> Checking YAML syntax (if PyYAML installed)..."
if python3 -c "import yaml" 2>/dev/null; then
  for f in .github/workflows/*.yml; do
    python3 -c 'import sys, yaml; yaml.safe_load(open(sys.argv[1], encoding="utf-8"))' "$f"
    echo "  OK: $f"
  done
else
  echo "  SKIP: PyYAML not installed locally"
fi

echo "All e404-4.19 preflight checks passed."
