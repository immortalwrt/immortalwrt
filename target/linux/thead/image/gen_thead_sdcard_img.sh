#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-only
#
# Generate a GPT SD-card image for T-Head TH1520 boards:
#   p1 boot   (FAT32, kernel FIT + boot.scr)
#   p2 rootfs (ext4/squashfs)
#
# U-Boot itself is not part of this image: on the Lichee Pi 4A the boot ROM
# loads U-Boot from eMMC/SPI (or via USB fastboot). The OS image lives on the
# SD card / eMMC and is located by U-Boot at mmc 1:1 (SD) or mmc 0:1 (eMMC).

set -e
[ $# -eq 5 ] || {
	echo "SYNTAX: $0 <file> <bootfs image> <rootfs image> <bootfs size MB> <rootfs size MB>"
	exit 1
}

OUTPUT="$1"
BOOTFS="$2"
ROOTFS="$3"
BOOTFSSIZE="$4"
ROOTFSSIZE="$5"

rm -f "$OUTPUT"

set -- $(ptgen -o "$OUTPUT" -g \
	-t ef -N boot -p ${BOOTFSSIZE}M \
	-t 83 -N rootfs -p ${ROOTFSSIZE}M)

BOOTOFFSET="$(($1 / 512))"
ROOTFSOFFSET="$(($3 / 512))"

dd bs=512 if="$BOOTFS" of="$OUTPUT" seek="$BOOTOFFSET" conv=notrunc
dd bs=512 if="$ROOTFS" of="$OUTPUT" seek="$ROOTFSOFFSET" conv=notrunc