#!/bin/bash
set -e

# change to your device
DEV=/dev/sda

echo "wiping first 64MB…"
dd if=/dev/zero of=$DEV bs=1M count=64

echo "writing env.img…"
dd if=env.img of=$DEV seek=$((0x0)) bs=512

echo "writing idblock.img…"
dd if=idblock.img of=$DEV seek=$((0x40)) bs=512

echo "writing uboot.img…"
dd if=uboot.img of=$DEV seek=$((0x440)) bs=512

echo "writing boot.img…"
dd if=boot.img of=$DEV seek=$((0x640)) bs=512

echo "writing oem.img…"
dd if=oem.img of=$DEV seek=$((0x10640)) bs=512

echo "writing userdata.img…"
dd if=userdata.img of=$DEV seek=$((0x110640)) bs=512

echo "writing rootfs.img…"
dd if=rootfs.img of=$DEV seek=$((0x190640)) bs=512

sync
echo "done :) "
