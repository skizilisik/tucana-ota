#!/bin/bash
K=$HOME/ksu_kernel/kernel
TC=$HOME/ksu_kernel/toolchain
CLANG=$TC/clang-r383902/bin
cd "$K"
export PATH="$CLANG:$PATH"
echo "[1] KSU Next v3.0.0 olddefconfig"
make O=out ARCH=arm64 SUBARCH=arm64 CC=clang CLANG_TRIPLE=aarch64-linux-gnu- CROSS_COMPILE=aarch64-linux-gnu- LD=ld.lld AR=llvm-ar NM=llvm-nm OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump STRIP=llvm-strip olddefconfig 2>&1 | tail -3
echo "[2] derleme devam"
make O=out ARCH=arm64 SUBARCH=arm64 CC=clang CLANG_TRIPLE=aarch64-linux-gnu- CROSS_COMPILE=aarch64-linux-gnu- LD=ld.lld AR=llvm-ar NM=llvm-nm OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump STRIP=llvm-strip -j$(nproc) Image.gz > /tmp/kernel_build.log 2>&1; tail -5 /tmp/kernel_build.log
ls -la arch/arm64/boot/Image.gz 2>/dev/null && echo DONE_KERNEL_BUILD
