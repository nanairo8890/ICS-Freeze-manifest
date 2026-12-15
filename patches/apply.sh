#!/usr/bin/env bash
# Applies the ICS Freeze fixes to a synced source tree, without committing them.
# Run it once from the root of the tree:  bash .repo/manifests/patches/apply.sh
set -euo pipefail
patches=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
device=device/xiaomi/mondrian
# HyperOS SELinux rules ported to Android 17 by LF52406
rules_url=https://github.com/PixelExperience-Reborn/android_device_xiaomi_mondrian
rules_commit=9308678f92c09d311fcf18961fc3ab38bf3caa27

for dir in vendor/aosp "$device"; do
    [ -e "$dir/.git" ] || { echo "Missing $dir: run this from the root of a synced tree" >&2; exit 1; }
    [ -z "$(git -C "$dir" status --porcelain)" ] || { echo "$dir has local changes: nothing was applied" >&2; exit 1; }
done

git -C vendor/aosp apply --index "$patches"/vendor_aosp/*.patch
git -C "$device" fetch -q "$rules_url" "$rules_commit"
git -C "$device" checkout -q "$rules_commit" -- sepolicy/hyperos
git -C "$device" apply --index "$patches"/device_xiaomi_mondrian/*.patch
echo "ICS Freeze fixes applied."
