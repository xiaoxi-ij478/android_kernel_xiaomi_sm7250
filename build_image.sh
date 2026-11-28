#!/bin/bash
./run_make.sh

cp out/arch/arm64/boot/Image ../../AIK-Linux-v3.8-ALL/AIK-Linux/split_img/boot.img-kernel
cp out/arch/arm64/boot/dts/vendor/qcom/lagoon.dtb ../../AIK-Linux-v3.8-ALL/AIK-Linux/split_img/boot.img-dtb

(cd ../../AIK-Linux-v3.8-ALL/AIK-Linux && ./repackimg.sh)

python3 ../libufdt/utils/src/mkdtboimg.py create \
    ../../AIK-Linux-v3.8-ALL/AIK-Linux/dtbo.img \
    --page_size=4096 \
    out/arch/arm64/boot/dts/vendor/qcom/*.dtbo
