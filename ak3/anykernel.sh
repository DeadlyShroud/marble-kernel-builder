### AnyKernel3 script for ACK 6.18 on the POCO F4 (munch)
## AnyKernel3 by osm0sis @ xda-developers

properties() { '
kernel.string=Munch Kernel 6.18 (SukiSU-Nova + SUSFS + KPM)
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

## boot: Image, the ramdisk of the slot stays
BLOCK=boot;
IS_SLOT_DEVICE=1;
SLOT_SELECT=active;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=0;
NO_MAGISK_CHECK=1;

. tools/ak3-core.sh;

split_boot;
flash_boot;

## vendor_boot: dtb, the ramdisk of the slot stays
BLOCK=vendor_boot;
reset_ak;

split_boot;
patch_cmdline "swiotlb=2048" "";
patch_cmdline "panic=5" "panic=5";
patch_cmdline "nmi_watchdog=panic" "";
patch_cmdline "sysctl.kernel.softlockup_panic=1" "";
patch_cmdline "ignore_loglevel" "";
patch_cmdline "log_buf_len=16M" "";
flash_boot;

## dtbo
flash_generic dtbo;
