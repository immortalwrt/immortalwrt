# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_NAME:=dsa-rtl837x
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/airjinkela/rtl837x-dsa-driver.git
PKG_SOURCE_DATE:=2026-12-23
PKG_SOURCE_VERSION:=8816694e38e60e24a5ba57923b76c0dc54285586
PKG_MIRROR_HASH:=294e87d309d8e36baadf769e887e0711eac489dff1a3c60b410c75e32b06f897

PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=StarField Xu <air_jinkela@163.com>

PKG_BUILD_PARALLEL:=1

include $(INCLUDE_DIR)/package.mk

define KernelPackage/dsa-rtl837x
  SUBMENU:=Network Devices
  TITLE:=Realtek RTL837x switch DSA support
  KCONFIG:= \
	CONFIG_NET_DSA_TAG_RTL8_4=y \
	CONFIG_NET_DSA_TAG_MXL_862XX_8021Q=y
  FILES:=$(PKG_BUILD_DIR)/src/rtl8372n_dsa.ko
  DEPENDS:=@TARGET_mediatek_filogic
  AUTOLOAD:=$(call AutoLoad,42,rtl8372n_dsa,1)
endef

define Build/Compile
	+$(KERNEL_MAKE) $(PKG_JOBS) \
		M="$(PKG_BUILD_DIR)/src" \
		CONFIG_RTL8372N_DSA=m \
		CONFIG_RTL8372N_DSA_DEBUG=n \
		modules
endef

$(eval $(call KernelPackage,dsa-rtl837x))
