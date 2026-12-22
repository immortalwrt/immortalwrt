#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_VERSION:=2026.10
PKG_RELEASE:=1
PKG_HASH:=3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015

PKG_MAINTAINER:=Sarah Maedel <openwrt@tbspace.de>

UBOOT_USE_BINMAN:=1
UBOOT_USE_INTREE_DTC:=1

include $(INCLUDE_DIR)/u-boot.mk
include $(INCLUDE_DIR)/package.mk
include ../arm-trusted-firmware-rockchip/atf-version.mk

# RK3328 and RK3399 clear UBOOT_IMAGE to let loaderimage pack uboot.img.
define U-Boot/Default
  BUILD_TARGET:=rockchip
  UBOOT_IMAGE:=u-boot-rockchip.bin
  UENV:=default
  HIDDEN:=1
endef


# RK3308 boards

define U-Boot/rk3308/Default
  BUILD_SUBTARGET:=armv8
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3308
  ATF:=$(RK3308_ATF)
  TPL:=$(RK3308_TPL)
endef

define U-Boot/rock-pi-s-rk3308
  $(U-Boot/rk3308/Default)
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3308-tpl-rock-pi-s
  TPL:=$(RK3308_TPL_ROCK_PI_S)
  NAME:=ROCK Pi S
  BUILD_DEVICES:= \
    radxa_rock-pi-s
endef


# RK3328 boards

define U-Boot/rk3328/Default
  BUILD_SUBTARGET:=armv8
  UBOOT_IMAGE:=
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3328
  ATF:=$(RK3328_ATF)
endef

define U-Boot/nanopi-r2c-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=NanoPi R2C
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r2c
endef

define U-Boot/nanopi-r2c-plus-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=NanoPi R2C Plus
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r2c-plus
endef

define U-Boot/nanopi-r2s-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=NanoPi R2S
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r2s
endef

define U-Boot/nanopi-r2s-plus-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=NanoPi R2S Plus
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r2s-plus
endef

define U-Boot/orangepi-r1-plus-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=Orange Pi R1 Plus
  BUILD_DEVICES:= \
    xunlong_orangepi-r1-plus
endef

define U-Boot/orangepi-r1-plus-lts-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=Orange Pi R1 Plus LTS
  BUILD_DEVICES:= \
    xunlong_orangepi-r1-plus-lts
endef

define U-Boot/roc-cc-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=ROC-RK3328-CC
  BUILD_DEVICES:= \
    firefly_roc-rk3328-cc
endef

define U-Boot/rock64-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=Rock64
  BUILD_DEVICES:= \
    pine64_rock64
endef

define U-Boot/rock-pi-e-rk3328
  $(U-Boot/rk3328/Default)
  NAME:=ROCK Pi E
  BUILD_DEVICES:= \
    radxa_rock-pi-e
endef


# RK3399 boards

define U-Boot/rk3399/Default
  BUILD_SUBTARGET:=armv8
  UBOOT_IMAGE:=
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3399
  ATF:=$(RK3399_ATF)
endef

define U-Boot/guangmiao-g4c-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=GuangMiao G4C
  BUILD_DEVICES:= \
    huake_guangmiao-g4c
endef

define U-Boot/nanopc-t4-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=NanoPC T4
  BUILD_DEVICES:= \
    friendlyarm_nanopc-t4
endef

define U-Boot/nanopi-r4s-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=NanoPi R4S
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r4s \
    friendlyarm_nanopi-r4s-enterprise
endef

define U-Boot/nanopi-r4se-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=NanoPi R4SE
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r4se
endef

define U-Boot/rock-4c-plus-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=ROCK 4C+
  BUILD_DEVICES:= \
    radxa_rock-4c-plus
endef

define U-Boot/rock-4se-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=ROCK 4SE
  BUILD_DEVICES:= \
    radxa_rock-4se
endef

define U-Boot/rock-pi-4-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=ROCK Pi 4
  BUILD_DEVICES:= \
    radxa_rock-pi-4a
endef

define U-Boot/rockpro64-rk3399
  $(U-Boot/rk3399/Default)
  NAME:=RockPro64
  BUILD_DEVICES:= \
    pine64_rockpro64
endef


# RK3528 boards

define U-Boot/rk3528/Default
  BUILD_SUBTARGET:=armv8
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3528
  ATF:=$(RK3528_ATF)
  TPL:=$(RK3528_TPL)
endef

define U-Boot/mangopi-m28c-rk3528
  $(U-Boot/rk3528/Default)
  NAME:=MangoPi M28C
  BUILD_DEVICES:= \
    widora_mangopi-m28c
endef

define U-Boot/mangopi-m28k-rk3528
  $(U-Boot/rk3528/Default)
  NAME:=MangoPi M28K
  BUILD_DEVICES:= \
    widora_mangopi-m28k
endef

define U-Boot/nanopi-zero2-rk3528
  $(U-Boot/rk3528/Default)
  NAME:=NanoPi R28S/Zero2
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r28s \
    friendlyarm_nanopi-zero2
endef

define U-Boot/radxa-e20c-rk3528
  $(U-Boot/rk3528/Default)
  NAME:=E20C
  BUILD_DEVICES:= \
    radxa_e20c
endef

define U-Boot/rock-2-rk3528
  $(U-Boot/rk3528/Default)
  NAME:=ROCK 2A/2F
  BUILD_DEVICES:= \
    radxa_rock-2a \
    radxa_rock-2f
endef


# RK3566 boards

define U-Boot/rk3566/Default
  BUILD_SUBTARGET:=armv8
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3566
  ATF:=$(RK3566_ATF)
  TPL:=$(RK3566_TPL)
endef

define U-Boot/nanopi-r3s-rk3566
  $(U-Boot/rk3566/Default)
  NAME:=NanoPi R3S
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r3s
endef

define U-Boot/radxa-cm3-io-rk3566
  $(U-Boot/rk3566/Default)
  NAME:=CM3 IO
  BUILD_DEVICES:= \
    radxa_cm3-io
endef

define U-Boot/radxa-zero-3-rk3566
  $(U-Boot/rk3566/Default)
  NAME:=ZERO 3E/3W
  BUILD_DEVICES:= \
    radxa_zero-3e \
    radxa_zero-3w
endef

define U-Boot/rock-3c-rk3566
  $(U-Boot/rk3566/Default)
  NAME:=ROCK 3C
  BUILD_DEVICES:= \
    radxa_rock-3c
endef

# RK3568 boards

define U-Boot/rk3568/Default
  BUILD_SUBTARGET:=armv8
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3568
  ATF:=$(RK3568_ATF)
  TPL:=$(RK3568_TPL)
endef

define U-Boot/9tripod-x3568-v4-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=9Tripod X3568 v4
  BUILD_DEVICES:= \
    9tripod_x3568-v4
endef

define U-Boot/bpi-r2-pro-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=Bananapi-R2 Pro
  BUILD_DEVICES:= \
    sinovoip_bpi-r2-pro
endef

define U-Boot/easepi-r1-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=LinkEase EasePi R1
  BUILD_DEVICES:= \
    linkease_easepi-r1
endef

define U-Boot/fastrhino-r66s-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=FastRhino R66S
  BUILD_DEVICES:= \
    lunzn_fastrhino-r66s
endef

define U-Boot/fastrhino-r68s-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=FastRhino R68S
  BUILD_DEVICES:= \
    lunzn_fastrhino-r68s
endef

define U-Boot/graperain-g3568-v2-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=Graperain G3568 v2
  BUILD_DEVICES:= \
    graperain_g3568-v2
endef

define U-Boot/lyt-t68m-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=LYT T68M
  BUILD_DEVICES:= \
    lyt_t68m
endef

define U-Boot/mmbox-anas3035-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=MMBOX ANAS3035
  BUILD_DEVICES:= \
    mmbox_anas3035
endef

define U-Boot/mrkaio-m68s-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=Mrkaio M68S
  BUILD_DEVICES:= \
    ezpro_mrkaio-m68s
endef

define U-Boot/nanopi-r5c-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=NanoPi R5C
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r5c
endef

define U-Boot/nanopi-r5s-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=NanoPi R5S
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r5s
endef

define U-Boot/photonicat-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=Photonicat
  BUILD_DEVICES:= \
    ariaboard_photonicat
endef

define U-Boot/radxa-e25-rk3568
  $(U-Boot/rk3568/Default)
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3568-tpl-e25
  TPL:=$(RK3568_TPL_E25)
  NAME:=E25
  BUILD_DEVICES:= \
    radxa_e25
endef

define U-Boot/roc-pc-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=Station P2
  BUILD_DEVICES:= \
    firefly_roc-rk3568-pc
endef

define U-Boot/rock-3a-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=ROCK 3A
  BUILD_DEVICES:= \
    radxa_rock-3a
endef

define U-Boot/rock-3b-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=ROCK 3B
  BUILD_DEVICES:= \
    radxa_rock-3b
endef

define U-Boot/sige3-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=Sige3
  BUILD_DEVICES:= \
    armsom_sige3
endef

define U-Boot/xiguapi-v3-rk3568
  $(U-Boot/rk3568/Default)
  NAME:=XiGuaPi V3
  BUILD_DEVICES:= \
    nlnet_xiguapi-v3
endef

# RK3576 boards

define U-Boot/rk3576/Default
  BUILD_SUBTARGET:=armv8
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3576
  ATF:=$(RK3576_ATF)
  TPL:=$(RK3576_TPL)
endef

define U-Boot/nanopi-m5-rk3576
  $(U-Boot/rk3576/Default)
  NAME:=NanoPi M5
  BUILD_DEVICES:= \
    friendlyarm_nanopi-m5
endef

define U-Boot/photonicat2-rk3576
  $(U-Boot/rk3576/Default)
  NAME:=Photonicat2
  BUILD_DEVICES:= \
    ariaboard_photonicat2
endef

define U-Boot/nanopi-r76s-rk3576
  $(U-Boot/rk3576/Default)
  NAME:=NanoPi R76S
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r76s
endef

define U-Boot/rock-4d-rk3576
  $(U-Boot/rk3576/Default)
  NAME:=ROCK 4D
  BUILD_DEVICES:= \
    radxa_rock-4d
endef


# RK358x boards

define U-Boot/rk358x/Default
  BUILD_SUBTARGET:=armv8
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rk3588
  ATF:=$(RK3588_ATF)
  TPL:=$(RK3588_TPL)
endef

define U-Boot/cyber3588-aib-rk3588
  $(U-Boot/rk358x/Default)
  NAME:=Cyber3588 AIB
  BUILD_DEVICES:= \
    cyber_cyber3588-aib
endef

define U-Boot/generic-rk3588
  $(U-Boot/rk358x/Default)
  NAME:=Generic RK358x board
  BUILD_DEVICES:= \
    radxa_e52c \
    radxa_rock-5b-plus \
    radxa_rock-5t
endef

define U-Boot/nanopc-t6-rk3588
  $(U-Boot/rk358x/Default)
  NAME:=NanoPC T6
  BUILD_DEVICES:= \
    friendlyarm_nanopc-t6
endef

define U-Boot/orangepi-5-plus-rk3588
  $(U-Boot/rk358x/Default)
  NAME:=OrangePi 5 Plus
  BUILD_DEVICES:= \
    xunlong_orangepi-5-plus
endef

define U-Boot/rock-5-itx-rk3588
  $(U-Boot/rk358x/Default)
  NAME:=ROCK 5 ITX/ITX+
  BUILD_DEVICES:= \
    radxa_rock-5-itx
endef

define U-Boot/rock5b-rk3588
  $(U-Boot/rk358x/Default)
  NAME:=ROCK 5B
  BUILD_DEVICES:= \
    radxa_rock-5b
endef

define U-Boot/sige7-rk3588
  $(U-Boot/rk358x/Default)
  NAME:=Sige7
  BUILD_DEVICES:= \
    armsom_sige7
endef


# RK3588S boards

define U-Boot/nanopi-r6c-rk3588s
  $(U-Boot/rk358x/Default)
  NAME:=NanoPi R6C
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r6c
endef

define U-Boot/nanopi-r6s-rk3588s
  $(U-Boot/rk358x/Default)
  NAME:=NanoPi R6S
  BUILD_DEVICES:= \
    friendlyarm_nanopi-r6s
endef

define U-Boot/orangepi-5-rk3588s
  $(U-Boot/rk358x/Default)
  NAME:=OrangePi 5
  BUILD_DEVICES:= \
    xunlong_orangepi-5
endef

define U-Boot/rock5a-rk3588s
  $(U-Boot/rk358x/Default)
  NAME:=ROCK 5A
  BUILD_DEVICES:= \
    radxa_rock-5a
endef

define U-Boot/rock-5c-rk3588s
  $(U-Boot/rk358x/Default)
  NAME:=ROCK 5C/5C Lite
  BUILD_DEVICES:= \
    radxa_rock-5c
endef

# RV1103/RV1106 boards

define U-Boot/rv1106/Default
  BUILD_SUBTARGET:=armv7
  DEPENDS:=+PACKAGE_u-boot-$(1):trusted-firmware-a-rv1106-tpl
  TPL:=$(RV1106_TPL)
endef

define U-Boot/luckfox-pico-mini-b-rv1103
  $(U-Boot/rv1106/Default)
  NAME:=Luckfox Pico Mini B
  UBOOT_IMAGE:=idbloader.img u-boot.img u-boot-rockchip-usb471.bin u-boot-rockchip-usb472.bin
  BUILD_DEVICES:= \
    luckfox_webbee
endef

UBOOT_TARGETS := \
  guangmiao-g4c-rk3399 \
  nanopc-t4-rk3399 \
  nanopi-r4s-rk3399 \
  nanopi-r4se-rk3399 \
  rock-4c-plus-rk3399 \
  rock-4se-rk3399 \
  rock-pi-4-rk3399 \
  rockpro64-rk3399 \
  rock-pi-s-rk3308 \
  nanopi-r2c-rk3328 \
  nanopi-r2c-plus-rk3328 \
  nanopi-r2s-rk3328 \
  nanopi-r2s-plus-rk3328 \
  orangepi-r1-plus-rk3328 \
  orangepi-r1-plus-lts-rk3328 \
  roc-cc-rk3328 \
  rock64-rk3328 \
  rock-pi-e-rk3328 \
  mangopi-m28c-rk3528 \
  mangopi-m28k-rk3528 \
  nanopi-zero2-rk3528 \
  radxa-e20c-rk3528 \
  rock-2-rk3528 \
  nanopi-r3s-rk3566 \
  radxa-cm3-io-rk3566 \
  radxa-zero-3-rk3566 \
  rock-3c-rk3566 \
  9tripod-x3568-v4-rk3568 \
  bpi-r2-pro-rk3568 \
  easepi-r1-rk3568 \
  fastrhino-r66s-rk3568 \
  fastrhino-r68s-rk3568 \
  graperain-g3568-v2-rk3568 \
  lyt-t68m-rk3568 \
  mmbox-anas3035-rk3568 \
  mrkaio-m68s-rk3568 \
  nanopi-r5c-rk3568 \
  nanopi-r5s-rk3568 \
  photonicat-rk3568 \
  xiguapi-v3-rk3568 \
  radxa-e25-rk3568 \
  roc-pc-rk3568 \
  rock-3a-rk3568 \
  rock-3b-rk3568 \
  sige3-rk3568 \
  nanopi-m5-rk3576 \
  nanopi-r76s-rk3576 \
  photonicat2-rk3576 \
  rock-4d-rk3576 \
  cyber3588-aib-rk3588 \
  nanopc-t6-rk3588 \
  generic-rk3588 \
  orangepi-5-plus-rk3588 \
  rock-5-itx-rk3588 \
  rock5b-rk3588 \
  sige7-rk3588 \
  nanopi-r6c-rk3588s \
  nanopi-r6s-rk3588s \
  orangepi-5-rk3588s \
  rock5a-rk3588s \
  rock-5c-rk3588s \
  luckfox-pico-mini-b-rv1103

UBOOT_CONFIGURE_VARS += USE_PRIVATE_LIBGCC=yes

UBOOT_CUSTOMIZE_CONFIG := \
	--disable TOOLS_MKEFICAPSULE \
	--set-str MKIMAGE_DTC_PATH $(PKG_BUILD_DIR)/scripts/dtc/dtc \
	$(if $(TPL),, \
		--disable CMD_DFU \
		--disable CMD_EFIDEBUG \
		--disable CMD_NVEDIT_EFI \
		--disable DFU_MMC \
		--disable EFI_CAPSULE_ON_DISK \
		--disable EFI_CAPSULE_FIRMWARE_RAW \
		--disable SPL_FIT_SIGNATURE \
		--disable USB_FUNCTION_FASTBOOT \
		--disable VIDEO \
	)

UBOOT_MAKE_FLAGS += \
  $(if $(ATF),BL31=$(STAGING_DIR_IMAGE)/$(ATF)) \
  $(if $(TPL),ROCKCHIP_TPL=$(STAGING_DIR_IMAGE)/$(TPL))

define Build/InstallDev
	$(INSTALL_DIR) $(STAGING_DIR_IMAGE)
ifneq ($(UBOOT_IMAGE),)
	$(foreach img,$(UBOOT_IMAGE), \
		$(CP) $(PKG_BUILD_DIR)/$(img) $(STAGING_DIR_IMAGE)/$(BUILD_VARIANT)-$(img);)
else ifneq ($(TPL),)
	$(CP) $(PKG_BUILD_DIR)/u-boot-rockchip.bin $(STAGING_DIR_IMAGE)/$(BUILD_VARIANT)-u-boot-rockchip.bin
else
	$(STAGING_DIR_IMAGE)/loaderimage --pack --uboot $(PKG_BUILD_DIR)/u-boot-dtb.bin $(PKG_BUILD_DIR)/uboot.img 0x800000
	$(CP) $(PKG_BUILD_DIR)/uboot.img $(STAGING_DIR_IMAGE)/$(BUILD_VARIANT)-uboot.img
endif
endef

define Package/u-boot/install/default
endef

$(eval $(call BuildPackage/U-Boot))
