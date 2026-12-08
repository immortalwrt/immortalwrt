# SPDX-License-Identifier: GPL-2.0-only
#
# T-Head TH1520 based boards (Lichee Pi 4A)

include $(TOPDIR)/rules.mk

ARCH:=riscv64
BOARD:=thead
BOARDNAME:=T-Head TH1520 boards
FEATURES:=ext4 squashfs rootfs-part
KERNELNAME:=Image dtbs
SUBTARGETS:=generic

KERNEL_PATCHVER:=6.18

include $(INCLUDE_DIR)/target.mk

define Target/Description
	Build firmware images for T-Head TH1520 based boards
	(e.g. Sipeed Lichee Pi 4A)
endef

$(eval $(call BuildTarget))