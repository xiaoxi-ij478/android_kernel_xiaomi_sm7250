#!/bin/sh
exec make \
    O=out \
    ARCH=arm64 \
    AS='ccache /opt/qcom/Snapdragon_llvm/bin/clang' \
    LD=/opt/qcom/Snapdragon_llvm/bin/aarch64-link \
    CC='ccache /opt/qcom/Snapdragon_llvm/bin/clang' \
    AR=/opt/qcom/Snapdragon_llvm/bin/llvm-ar \
    NM=/opt/qcom/Snapdragon_llvm/bin/llvm-nm \
    STRIP=/opt/qcom/Snapdragon_llvm/bin/llvm-strip \
    OBJCOPY=/opt/qcom/Snapdragon_llvm/bin/llvm-objcopy \
    OBJDUMP=/opt/qcom/Snapdragon_llvm/bin/llvm-objdump \
    CROSS_COMPILE=aarch64-linux-gnu- \
    KCFLAGS='-fuse-ld=qcld' \
    "$@"
