# SPDX-License-Identifier: GPL-2.0-only
#
# T-Head TH1520 (Lichee Pi 4A) image generation

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/image.mk

FAT32_BLOCK_SIZE=1024
FAT32_BLOCKS=$(shell echo $$(($(CONFIG_THEAD_SD_BOOT_PARTSIZE)*1024*1024/$(FAT32_BLOCK_SIZE))))

# Where the FIT is loaded by U-Boot (boot.scr / bootcmd)
KERNEL_LOADADDR:=0x31000000
DEVICE_DTS_LOADADDR:=0x40000000

define Build/riscv-sdcard
	rm -f $@.boot
	mkfs.fat -C $@.boot $(FAT32_BLOCKS)
	mcopy -i $@.boot $(IMAGE_KERNEL) ::uImage
	$(STAGING_DIR_HOST)/bin/mkimage -C none -A riscv -T script \
		-d $(TOPDIR)/target/linux/thead/image/boot.cmd $@.boot.scr
	mcopy -i $@.boot $@.boot.scr ::boot.scr
	./gen_thead_sdcard_img.sh $@ $@.boot $(IMAGE_ROOTFS) \
		$(CONFIG_THEAD_SD_BOOT_PARTSIZE) $(CONFIG_TARGET_ROOTFS_PARTSIZE)
endef

define Build/copy-uboot
	$(CP) $(STAGING_DIR_IMAGE)/th1520_lpi4a-u-boot-with-spl.bin $@
endef

define Device/Default
  PROFILES := Default
  KERNEL_NAME := Image
  KERNEL = kernel-bin | gzip | fit gzip $$(DTS_DIR)/$$(DEVICE_DTS).dtb
  IMAGES := sdcard.img.gz emmc.img.gz u-boot-with-spl.bin
  IMAGE/sdcard.img.gz := riscv-sdcard | append-metadata | gzip
  IMAGE/emmc.img.gz := riscv-sdcard | append-metadata | gzip
  IMAGE/u-boot-with-spl.bin := copy-uboot
endef

define Device/sipeed_lichee-pi-4a
  DEVICE_VENDOR := Sipeed
  DEVICE_MODEL := Lichee Pi 4A (TH1520)
  DEVICE_DTS := thead/th1520-lichee-pi-4a
  DEVICE_PACKAGES :=
  SUPPORTED_DEVICES += lichee_pi_4a
endef
TARGET_DEVICES += sipeed_lichee-pi-4a

$(eval $(call BuildImage))