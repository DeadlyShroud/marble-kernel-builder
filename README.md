# Munch Kernel Builder (6.18)

GitHub Actions AnyKernel3 builder for **POCO F4 / Redmi K40S (`munch` / `munchin`)**, targeting only:
- **[`DeadlyShroud/kernel_munch-6.18`](https://github.com/DeadlyShroud/kernel_munch-6.18)** (`android17-6.18`)
  - **SukiSU-Nova (`builtin`)** submodule
  - **SUSFS `v2.4.0`** (in-tree)
  - **KPM** (KernelPatch `0.14.0`, SHA-256 verified)
  - **Module signing flags**: `CONFIG_MODULES=y`, `# CONFIG_MODULE_FORCE_LOAD is not set`, `CONFIG_MODULE_UNLOAD=y`, `CONFIG_MODVERSIONS=y`, `CONFIG_MODULE_SIG=y`, `# CONFIG_MODULE_SIG_FORCE is not set`, `CONFIG_MODULE_SIG_ALL=y`, `CONFIG_MODULE_SIG_SHA512=y`, `CONFIG_MODULE_SIG_HASH="sha512"`
  - **Toolchain**: Neutron Clang `06092026`

> **Backup warning:** Always back up `boot`, `vendor_boot`, and `dtbo` before flashing. `Image`, `dtb`, and `dtbo.img` in each zip must remain paired.

## Usage
Open **Actions → Build Munch Kernel (6.18) → Run workflow** (or run via `gh workflow run build-matrix.yml`).
