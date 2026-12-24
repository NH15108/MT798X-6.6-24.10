#!/bin/sh
# Build pure-AP firmware for Ruijie RG-X60 Pro (stock / 107m partition layouts).
# Run on Debian/Ubuntu x86_64 as a normal (non-root) user.
set -e

cd "$(dirname "$0")"

# Restore executable bits (e.g. after copying from Windows)
find . -path ./.git -prune -o -type f -exec chmod +x {} +

# Apply core source-tree modifications (idempotent)
if git apply --check ap-core.patch 2>/dev/null; then
	git apply ap-core.patch
fi

cp -f defconfig/mt7986-x60pro-ap.config .config
./scripts/feeds update -a
./scripts/feeds install -a
make defconfig
make -j"$(nproc)" download
make -j"$(nproc)"

echo
echo "=== X60 Pro pure AP sysupgrade images ==="
ls -lh bin/targets/mediatek/filogic/*ruijie-rg-x60-pro*sysupgrade.bin
