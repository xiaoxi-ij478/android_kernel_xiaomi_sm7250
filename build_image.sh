#!/bin/bash
./run_make.sh

cp out/arch/arm64/boot/Image ../AIK-Linux-v3.8-ALL/AIK-Linux/split_img/boot.img-kernel
cp out/arch/arm64/boot/dts/vendor/qcom/lagoon.dtb ../AIK-Linux-v3.8-ALL/AIK-Linux/split_img/boot.img-dtb

pushd ../AIK-Linux-v3.8-ALL/AIK-Linux
./repackimg.sh
popd

python3 ../android_repo/libufdt/utils/src/mkdtboimg.py create \
    dtbo.img \
    --page_size=4096 \
    out/arch/arm64/boot/dts/vendor/qcom/*.dtbo
