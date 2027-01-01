# Munch Kernel Builder (4.19)

GitHub Actions AnyKernel3 builder for **POCO F4 / Redmi K40S (`munch` / `munchin`)**, targeting:
- **[`DeadlyShroud/xiaomi_sm8250_kernel_e404_fork`](https://github.com/DeadlyShroud/xiaomi_sm8250_kernel_e404_fork)** (`stable-beta`, preset `e404-4.19`)
- **[`DeadlyShroud/xiaomi_sm8250_kernel_e404`](https://github.com/DeadlyShroud/xiaomi_sm8250_kernel_e404)** (`staging-bpf`, preset `e404-4.19-bpf`)
- **[`DeadlyShroud/kernel_sm8250`](https://github.com/DeadlyShroud/kernel_sm8250)** (`stable`, preset `noroi-4.19`, FakeDreamer snowdrop, no SHA-512 module flags)
  - **Kernel**: SM8250 Linux `4.19` (`vendor/munch_defconfig`)
  - **SukiSU-Nova (`builtin`)** submodule
  - **SUSFS `v2.4.0`** (in-tree)
  - **KPM** (KernelPatch `0.14.0`, SHA-256 verified)
  - **KProfiles `3.0.0`** (with `auto_kprofiles` via MI DRM notifier)
  - **Module signing flags**: `CONFIG_MODULES=y`, `# CONFIG_MODULE_FORCE_LOAD is not set`, `CONFIG_MODULE_UNLOAD=y`, `CONFIG_MODVERSIONS=y`, `CONFIG_MODULE_SIG=y`, `# CONFIG_MODULE_SIG_FORCE is not set`, `CONFIG_MODULE_SIG_ALL=y`, `CONFIG_MODULE_SIG_SHA512=y`, `CONFIG_MODULE_SIG_HASH="sha512"`
  - **Toolchain**: Neutron Clang `06092026` (+ `arm-linux-gnueabi-` compat binutils)
  - **Packaging**: AnyKernel3 (`osm0sis` upstream + custom `ak3/anykernel.sh` using `split_boot`/`flash_boot` only so `boot` and `vendor_boot` recovery ramdisks stay untouched)

> **Backup warning:** Always back up `boot`, `vendor_boot`, and `dtbo` before flashing. `Image`, `dtb`, and `dtbo.img` in each zip must remain paired.

## Usage
Open **Actions → Build Munch Kernel (4.19) → Run workflow**, or trigger via CLI:

```bash
gh workflow run build-matrix.yml \
  -R DeadlyShroud/marble-kernel-builder \
  -f kernel_source=e404-4.19 \
  -f ksu=on \
  -f kpm=on
```

### Workflow Inputs
| Input | Default | Description |
| --- | --- | --- |
| `kernel_source` | `e404-4.19` | Kernel preset (SM8250 4.19 stable-beta) |
| `source_ref` | `""` | Optional branch/tag/commit override (blank = `stable-beta`) |
| `ksu` | `on` | Build with SukiSU-Nova + SUSFS v2.4.0 (`on` / `off`) |
| `kpm` | `on` | Patch `Image` with KernelPatch `0.14.0` KPM (`on` / `off`) |
| `lto` | `default` | LTO mode override (`default` / `none` / `thin` / `full`) |
| `enable_ccache` | `true` | Reuse ccache between runs |
| `create_draft_release` | `false` | Publish built ZIP to a draft GitHub Release |

## Local Preflight Check
```bash
bash tests/test-munch-config.sh
```
