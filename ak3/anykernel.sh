### AnyKernel3 script for e404-4.19 on the POCO F4 (munch)
## AnyKernel3 by osm0sis @ xda-developers
##
## Uses split_boot/flash_boot ONLY (never dump_boot/write_boot) so the
## boot and vendor_boot ramdisks (including recovery) remain untouched.

properties() { '
kernel.string=Munch 4.19 (SukiSU-Nova + SUSFS + KPM)
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=munch
device.name2=munchin
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; }

## boot: replace Image only; keep boot ramdisk (and recovery if hdr v2) untouched
BLOCK=boot;
IS_SLOT_DEVICE=auto;
SLOT_SELECT=active;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=0;
NO_MAGISK_CHECK=1;

. tools/ak3-core.sh;

if [ -e "/dev/block/bootdevice/by-name/vendor_boot$SLOT" ] || [ -e "/dev/block/by-name/vendor_boot$SLOT" ]; then
  # Ensure dtb is routed to vendor_boot even if vendor_v3_setup did not fire
  if [ -f "$AKHOME/dtb" ]; then
    mkdir -p "$AKHOME/vendor_boot-files";
    mv -f "$AKHOME/dtb" "$AKHOME/vendor_boot-files/dtb";
  fi;

  split_boot;
  flash_boot;

  ## vendor_boot (hdr v3 VAB): replace dtb only; keep vendor/recovery ramdisk untouched
  BLOCK=vendor_boot;
  reset_ak;

  split_boot;
  flash_boot;
else
  # Header v2 / non-vendor_boot fallback: replace Image (and dtb if present) in boot
  split_boot;
  flash_boot;
fi;

## dtbo
flash_generic dtbo;
