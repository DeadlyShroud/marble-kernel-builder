#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Checking JSON syntax..."
python3 -m json.tool config/kernel-sources.json >/dev/null
python3 - <<'PY'
import json
data = json.load(open("config/kernel-sources.json", encoding="utf-8"))
assert set(data.keys()) == {"munch-6.18", "e404-4.19", "munch-7.4"}, list(data.keys())
assert data["munch-6.18"]["repo"] == "DeadlyShroud/kernel_munch-6.18"
assert data["munch-6.18"]["default_ref"] == "android17-6.18"
assert data["e404-4.19"]["repo"] == "DeadlyShroud/xiaomi_sm8250_kernel_e404_fork"
assert data["e404-4.19"]["default_ref"] == "stable-beta"
assert data["munch-7.4"]["repo"] == "DeadlyShroud/android_kernel_xiaomi_munch"
assert data["munch-7.4"]["default_ref"] == "7.4-stable"
print("  OK: config/kernel-sources.json targets munch-6.18, e404-4.19, and munch-7.4")
PY

echo "==> Checking shell syntax..."
bash -n ak3/anykernel.sh
bash -n tests/test-munch-config.sh
echo "  OK: shell syntax valid"

echo "==> Checking config/munch.env..."
# shellcheck source=/dev/null
source config/munch.env
for v in SOURCE_REPO_DEFAULT SOURCE_REF_DEFAULT NEUTRON_CLANG_URL KERNELPATCH_BASE_URL KPIMG_SHA256 KPTOOLS_SHA256; do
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

echo "All munch-6.18 preflight checks passed."
