#!/bin/bash
set -e
K=$HOME/ksu_kernel/kernel
TC=$HOME/ksu_kernel/toolchain
OUT=$K/out
CLANG=$TC/clang-r383902/bin
GCC=$TC/gcc-4.9/bin

cd "$K"

echo "[1/4] temizlik + defconfig"
rm -rf out
make O=out ARCH=arm64 SUBARCH=arm64 vendor/sdmsteppe-perf_defconfig

echo "[2/4] fragment birlestirme"
printf 'CONFIG_KSU=y\nCONFIG_KPROBES=y\n' > /tmp/ksu.config
scripts/kconfig/merge_config.sh -m -O out out/.config \
  arch/arm64/configs/vendor/tucana.config \
  arch/arm64/configs/vendor/oneui-port.config \
  arch/arm64/configs/vendor/erofs.config \
  arch/arm64/configs/vendor/debugfs.config \
  /tmp/ksu.config
make O=out ARCH=arm64 olddefconfig

echo "[3/4] KSU kontrol"
grep -E '^CONFIG_(KSU|KPROBES|EXT4_FS)=' out/.config

echo "[4/4] derleme"
export PATH="$CLANG:$PATH"
make O=out ARCH=arm64 SUBARCH=arm64 \
  CC=clang \
  CLANG_TRIPLE=aarch64-linux-gnu- \
  CROSS_COMPILE=aarch64-linux-gnu- \
  CROSS_COMPILE_ARM32=arm-linux-gnueabi- \
  LD=ld.lld \
  AR=llvm-ar \
  NM=llvm-nm \
  OBJCOPY=llvm-objcopy \
  OBJDUMP=llvm-objdump \
  STRIP=llvm-strip \
  PATH="$CLANG:$GCC:$PATH" \
  -j$(nproc) \
  Image.gz

ls -la arch/arm64/boot/Image.gz
echo DONE_KERNEL_BUILD
