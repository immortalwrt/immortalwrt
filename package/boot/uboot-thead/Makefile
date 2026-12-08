# SPDX-License-Identifier: GPL-2.0-only
#
# T-Head TH1520 / Lichee Pi 4A U-Boot
#
# Builds u-boot-with-spl.bin (SPL + DDR firmware + OpenSBI + U-Boot proper).
# The result is flashed to the board through USB fastboot:
#     fastboot flash ram u-boot-with-spl.bin
#     fastboot reboot

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_VERSION:=2026.10
PKG_RELEASE:=1
PKG_HASH:=3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015

PKG_MAINTAINER:=Zixian Zeng <sycamoremoon376@gmail.com>

UBOOT_USE_BINMAN:=1
UBOOT_USE_INTREE_DTC:=1

include $(INCLUDE_DIR)/u-boot.mk
include $(INCLUDE_DIR)/package.mk

define U-Boot/Default
  BUILD_TARGET:=thead
  BUILD_SUBTARGET:=generic
  UBOOT_IMAGE:=u-boot-with-spl.bin
  DEFAULT:=y
endef

define U-Boot/th1520_lpi4a
  NAME:=T-Head TH1520 Lichee Pi 4A
  BUILD_DEVICES:=sipeed_lichee-pi-4a
  OPENSBI:=generic
  DEPENDS:=+opensbi_generic
endef

UBOOT_TARGETS := th1520_lpi4a

UBOOT_MAKE_FLAGS += \
	OPENSBI=$(STAGING_DIR_IMAGE)/fw_dynamic-$(OPENSBI).bin

define Build/Prepare
	$(call Build/Prepare/Default)
	$(CP) $(CURDIR)/files/th1520-ddr-firmware.bin $(PKG_BUILD_DIR)/th1520-ddr-firmware.bin
endef

define Build/InstallDev
	$(INSTALL_DIR) $(STAGING_DIR_IMAGE)
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/$(UBOOT_IMAGE) \
		$(STAGING_DIR_IMAGE)/$(BUILD_VARIANT)-$(UBOOT_IMAGE)
endef

$(eval $(call BuildPackage/U-Boot))