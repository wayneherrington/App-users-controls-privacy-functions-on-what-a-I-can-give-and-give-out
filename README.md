# OpenWrt firmware build

This repository builds OpenWrt firmware through GitHub Actions.

## Build locally

Place the generated OpenWrt `.config` file in the repository root, then run:

```bash
git clone --depth 1 --branch openwrt-24.10 https://github.com/openwrt/openwrt
cp -f .config openwrt/.config
cd openwrt
../diy-part1.sh
./scripts/feeds update -a
./scripts/feeds install -a
../diy-part2.sh
make defconfig
make download -j"$(nproc)"
make -j"$(nproc)"
```

The workflow is started with **Actions > Build OpenWrt firmware > Run workflow**. Firmware images are published as the `openwrt-firmware` workflow artifact.