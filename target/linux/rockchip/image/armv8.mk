# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2020 Sarah Maedel

define Device/rk3308
  SOC := rk3308
  KERNEL_LOADADDR := 0x03000000
  BOOT_FLOW := pine64-img
endef

define Device/rk3328
  SOC := rk3328
  KERNEL_LOADADDR := 0x03200000
  BOOT_FLOW := pine64-bin
endef

define Device/rk3399
  SOC := rk3399
  KERNEL_LOADADDR := 0x03200000
  BOOT_FLOW := pine64-bin
endef

define Device/rk3528
  SOC := rk3528
  KERNEL_LOADADDR := 0x03000000
  BOOT_FLOW := pine64-img
endef

define Device/rk3566
  SOC := rk3566
  KERNEL_LOADADDR := 0x03000000
  BOOT_FLOW := pine64-img
endef

define Device/rk3568
  SOC := rk3568
  KERNEL_LOADADDR := 0x03000000
  BOOT_FLOW := pine64-img
endef

define Device/rk3576
  SOC := rk3576
  KERNEL_LOADADDR := 0x43000000
  BOOT_FLOW := pine64-img
endef

define Device/rk3582
  SOC := rk3582
  KERNEL_LOADADDR := 0x03000000
  BOOT_FLOW := pine64-img
endef

define Device/rk3588
  SOC := rk3588
  KERNEL_LOADADDR := 0x03000000
  BOOT_FLOW := pine64-img
endef

define Device/rk3588s
  SOC := rk3588s
  KERNEL_LOADADDR := 0x03000000
  BOOT_FLOW := pine64-img
endef

define Device/IfnameMigration
  DEVICE_COMPAT_VERSION := 1.1
  DEVICE_COMPAT_MESSAGE := Network interface names have been changed
endef

define Device/9tripod_x3568-v4
  $(Device/rk3568)
  DEVICE_VENDOR := 9Tripod
  DEVICE_MODEL := X3568
  DEVICE_VARIANT := v4
  DEVICE_DTS := rk3568-9tripod-x3568-v4
  SUPPORTED_DEVICES := ninetripod,x3568-v4
  DEVICE_PACKAGES := blkdiscard block-mount kmod-ata-ahci-dwc kmod-nvme kmod-hwmon-pwmfan \
	kmod-input-adc-keys kmod-rtc-pcf8563 kmod-brcmfmac wpad-openssl \
	brcmfmac-firmware-43752-sdio brcmfmac-nvram-43752-sdio
  UBOOT_DEVICE_NAME := 9tripod-x3568-v4-rk3568
endef
TARGET_DEVICES += 9tripod_x3568-v4

define Device/ariaboard_photonicat
  $(Device/rk3568)
  DEVICE_VENDOR := Ariaboard
  DEVICE_MODEL := Photonicat
  DEVICE_PACKAGES := pcat-mgr kmod-ath10k-sdio ath10k-firmware-qca9377-sdio wpad-openssl \
	kmod-usb-net-cdc-mbim kmod-usb-net-qmi-wwan kmod-usb-serial-option uqmi
endef
TARGET_DEVICES += ariaboard_photonicat

define Device/ariaboard_photonicat2
  $(Device/rk3576)
  DEVICE_VENDOR := Ariaboard
  DEVICE_MODEL := Photonicat2
  DEVICE_PACKAGES := kmod-photonicat-pm kmod-aic8800-usb wpad-openssl kmod-usb-net-cdc-mbim \
	kmod-usb-net-qmi-wwan kmod-usb-serial-option uqmi
endef
TARGET_DEVICES += ariaboard_photonicat2

define Device/armsom_sige3
  $(Device/rk3568)
  DEVICE_VENDOR := ArmSoM
  DEVICE_MODEL := Sige3
  DEVICE_DTS := rk3568-armsom-sige3
  DEVICE_PACKAGES := kmod-brcmfmac kmod-r8125 wpad-openssl \
	brcmfmac-firmware-43752-sdio brcmfmac-nvram-43752-sdio
endef
TARGET_DEVICES += armsom_sige3

define Device/armsom_sige7
  $(Device/rk3588)
  DEVICE_VENDOR := ArmSoM
  DEVICE_MODEL := Sige7
  DEVICE_ALT0_VENDOR := Bananapi
  DEVICE_ALT0_MODEL := BPi-M7
  DEVICE_DTS := rk3588-armsom-sige7
  DEVICE_PACKAGES := kmod-brcmfmac kmod-r8125 wpad-openssl \
	brcmfmac-firmware-43752-pcie brcmfmac-nvram-43752-pcie
endef
TARGET_DEVICES += armsom_sige7

define Device/cyber_cyber3588-aib
  $(Device/rk3588)
  DEVICE_VENDOR := Cyber
  DEVICE_MODEL := 3588 AIB
  DEVICE_PACKAGES := kmod-ata-ahci-dwc kmod-r8125 kmod-mt7921e wpad-openssl \
	kmod-hwmon-pwmfan kmod-usb-net-cdc-mbim kmod-usb-net-qmi-wwan \
	kmod-usb-serial-option uqmi
endef
TARGET_DEVICES += cyber_cyber3588-aib

define Device/ezpro_mrkaio-m68s
  $(Device/rk3568)
  DEVICE_VENDOR := EZPRO
  DEVICE_MODEL := Mrkaio M68S
  DEVICE_PACKAGES := kmod-ata-ahci-dwc
endef
TARGET_DEVICES += ezpro_mrkaio-m68s

define Device/firefly_roc-rk3328-cc
  $(Device/rk3328)
  DEVICE_VENDOR := Firefly
  DEVICE_MODEL := ROC-RK3328-CC
  DEVICE_DTS := rk3328-roc-cc
  UBOOT_DEVICE_NAME := roc-cc-rk3328
endef
TARGET_DEVICES += firefly_roc-rk3328-cc

define Device/firefly_roc-rk3568-pc
  $(Device/rk3568)
  DEVICE_VENDOR := Firefly
  DEVICE_MODEL := Station P2
  DEVICE_ALT0_VENDOR := Firefly
  DEVICE_ALT0_MODEL := ROC-RK3568-PC
  DEVICE_DTS := rk3568-roc-pc
  SUPPORTED_DEVICES := firefly,rk3568-roc-pc
  UBOOT_DEVICE_NAME := roc-pc-rk3568
  DEVICE_PACKAGES := kmod-ata-ahci-dwc kmod-brcmfmac wpad-openssl \
	brcmfmac-firmware-43752-sdio brcmfmac-nvram-43752-sdio
endef
TARGET_DEVICES += firefly_roc-rk3568-pc

define Device/friendlyarm_nanopc-t4
  $(Device/rk3399)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPC T4
  DEVICE_PACKAGES := kmod-brcmfmac wpad-openssl \
	brcmfmac-firmware-4356-sdio brcmfmac-nvram-4356-sdio \
	kmod-button-hotplug kmod-input-adc-keys
endef
TARGET_DEVICES += friendlyarm_nanopc-t4

define Device/friendlyarm_nanopc-t6
  $(Device/rk3588)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPC T6
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8125
endef
TARGET_DEVICES += friendlyarm_nanopc-t6

define Device/friendlyarm_nanopi-m5
  $(Device/rk3576)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi M5
  DEVICE_PACKAGES := blkdiscard block-mount kmod-button-hotplug kmod-input-adc-keys kmod-nvme
endef
TARGET_DEVICES += friendlyarm_nanopi-m5

define Device/friendlyarm_nanopi-r28s
  $(Device/rk3528)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R28S
  UBOOT_DEVICE_NAME := nanopi-zero2-rk3528
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8169
endef
TARGET_DEVICES += friendlyarm_nanopi-r28s

define Device/friendlyarm_nanopi-r2c
  $(Device/rk3328)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R2C
  DEVICE_PACKAGES := kmod-usb-net-rtl8152
endef
TARGET_DEVICES += friendlyarm_nanopi-r2c

define Device/friendlyarm_nanopi-r2c-plus
  $(Device/rk3328)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R2C Plus
  DEVICE_PACKAGES := kmod-usb-net-rtl8152
endef
TARGET_DEVICES += friendlyarm_nanopi-r2c-plus

define Device/friendlyarm_nanopi-r2s
  $(Device/rk3328)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R2S
  DEVICE_PACKAGES := kmod-usb-net-rtl8152
endef
TARGET_DEVICES += friendlyarm_nanopi-r2s

define Device/friendlyarm_nanopi-r2s-plus
  $(Device/rk3328)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R2S Plus
  DEVICE_PACKAGES := kmod-rtw88-8822cs kmod-usb-net-rtl8152 wpad-openssl
endef
TARGET_DEVICES += friendlyarm_nanopi-r2s-plus

define Device/friendlyarm_nanopi-r3s
  $(Device/rk3566)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R3S
  DEVICE_PACKAGES := kmod-r8169
endef
TARGET_DEVICES += friendlyarm_nanopi-r3s

define Device/friendlyarm_nanopi-r4s
  $(Device/rk3399)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R4S
  DEVICE_PACKAGES := kmod-r8169
endef
TARGET_DEVICES += friendlyarm_nanopi-r4s

define Device/friendlyarm_nanopi-r4se
  $(Device/rk3399)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R4SE
  DEVICE_PACKAGES := kmod-r8169
endef
TARGET_DEVICES += friendlyarm_nanopi-r4se

define Device/friendlyarm_nanopi-r4s-enterprise
  $(Device/rk3399)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R4S Enterprise Edition
  UBOOT_DEVICE_NAME := nanopi-r4s-rk3399
  DEVICE_PACKAGES := kmod-r8169
endef
TARGET_DEVICES += friendlyarm_nanopi-r4s-enterprise

define Device/friendlyarm_nanopi-r5c
  $(Device/rk3568)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R5C
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8125 kmod-rtw88-8822ce rtl8822ce-firmware wpad-openssl
endef
TARGET_DEVICES += friendlyarm_nanopi-r5c

define Device/friendlyarm_nanopi-r5s
  $(Device/rk3568)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R5S
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8125
endef
TARGET_DEVICES += friendlyarm_nanopi-r5s

define Device/friendlyarm_nanopi-r6c
  $(Device/rk3588s)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R6C
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8125
endef
TARGET_DEVICES += friendlyarm_nanopi-r6c

define Device/friendlyarm_nanopi-r6s
  $(Device/rk3588s)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R6S
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8125
endef
TARGET_DEVICES += friendlyarm_nanopi-r6s

define Device/friendlyarm_nanopi-r76s
  $(Device/rk3576)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi R76S
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8125 kmod-rtw88-8822cs wpad-openssl
endef
TARGET_DEVICES += friendlyarm_nanopi-r76s

define Device/friendlyarm_nanopi-zero2
  $(Device/rk3528)
  DEVICE_VENDOR := FriendlyARM
  DEVICE_MODEL := NanoPi Zero2
  DEVICE_PACKAGES := kmod-rtw88-8822ce wpad-openssl
endef
TARGET_DEVICES += friendlyarm_nanopi-zero2

define Device/graperain_g3568-v2
  $(Device/rk3568)
  DEVICE_VENDOR := Graperain
  DEVICE_MODEL := G3568
  DEVICE_VARIANT := v2
  DEVICE_DTS := rk3568-graperain-g3568-v2
  DEVICE_PACKAGES := blkdiscard block-mount kmod-ata-ahci-dwc kmod-nvme kmod-hwmon-pwmfan \
	kmod-input-adc-keys kmod-rtc-pcf8563 kmod-brcmfmac wpad-openssl \
	brcmfmac-firmware-4356-sdio brcmfmac-nvram-4356-sdio
  UBOOT_DEVICE_NAME := graperain-g3568-v2-rk3568
endef
TARGET_DEVICES += graperain_g3568-v2

define Device/huake_guangmiao-g4c
  $(Device/rk3399)
  DEVICE_VENDOR := Huake-Cloud
  DEVICE_MODEL := GuangMiao G4C
  DEVICE_PACKAGES := kmod-r8169
endef
TARGET_DEVICES += huake_guangmiao-g4c

define Device/linkease_easepi-r1
  $(Device/rk3568)
  DEVICE_VENDOR := LinkEase
  DEVICE_MODEL := EasePi R1
  DEVICE_PACKAGES := blkdiscard block-mount kmod-button-hotplug kmod-input-adc-keys kmod-nvme kmod-r8125
endef
TARGET_DEVICES += linkease_easepi-r1

define Device/lunzn_fastrhino-r66s
  $(Device/rk3568)
  DEVICE_VENDOR := Lunzn
  DEVICE_MODEL := FastRhino R66S
  DEVICE_PACKAGES := kmod-r8125
endef
TARGET_DEVICES += lunzn_fastrhino-r66s

define Device/lunzn_fastrhino-r68s
  $(Device/rk3568)
  $(Device/IfnameMigration)
  DEVICE_VENDOR := Lunzn
  DEVICE_MODEL := FastRhino R68S
  DEVICE_PACKAGES := kmod-r8125
endef
TARGET_DEVICES += lunzn_fastrhino-r68s

define Device/lyt_t68m
  $(Device/rk3568)
  DEVICE_VENDOR := LYT
  DEVICE_MODEL := T68M
  DEVICE_DTS := rk3568-lyt-t68m
  UBOOT_DEVICE_NAME := lyt-t68m-rk3568
  DEVICE_PACKAGES := kmod-r8125 kmod-mt7921e wpad-openssl
endef
TARGET_DEVICES += lyt_t68m

define Device/mmbox_anas3035
  $(Device/rk3568)
  DEVICE_VENDOR := MMBOX
  DEVICE_MODEL := ANAS3035
  DEVICE_DTS := rk3568-mmbox-anas3035
  UBOOT_DEVICE_NAME := mmbox-anas3035-rk3568
  DEVICE_PACKAGES := kmod-r8125 kmod-ata-ahci-dwc kmod-hwmon-pwmfan kmod-hwmon-drivetemp
endef
TARGET_DEVICES += mmbox_anas3035

define Device/nlnet_xiguapi-v3
  $(Device/rk3568)
  DEVICE_VENDOR := NLnet
  DEVICE_MODEL := XiGuaPi V3
  DEVICE_PACKAGES := kmod-hwmon-pwmfan kmod-input-adc-keys
endef
TARGET_DEVICES += nlnet_xiguapi-v3

define Device/pine64_rock64
  $(Device/rk3328)
  DEVICE_VENDOR := Pine64
  DEVICE_MODEL := Rock64
endef
TARGET_DEVICES += pine64_rock64

define Device/pine64_rockpro64
  $(Device/rk3399)
  DEVICE_VENDOR := Pine64
  DEVICE_MODEL := RockPro64
  SUPPORTED_DEVICES += pine64,rockpro64-v2.1
endef
TARGET_DEVICES += pine64_rockpro64

define Device/radxa_cm3-io
  $(Device/rk3566)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := CM3 IO
  DEVICE_DTS := rk3566-radxa-cm3-io
  UBOOT_DEVICE_NAME := radxa-cm3-io-rk3566
endef
TARGET_DEVICES += radxa_cm3-io

define Device/radxa_e20c
  $(Device/rk3528)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := E20C
  DEVICE_DTS := rk3528-radxa-e20c
  UBOOT_DEVICE_NAME := radxa-e20c-rk3528
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-r8169
endef
TARGET_DEVICES += radxa_e20c

define Device/radxa_e25
  $(Device/rk3568)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := E25
  DEVICE_DTS := rk3568-radxa-e25
  UBOOT_DEVICE_NAME := radxa-e25-rk3568
  BOOT_SCRIPT := radxa-e25
  DEVICE_PACKAGES := kmod-r8125 kmod-ata-ahci-dwc
endef
TARGET_DEVICES += radxa_e25

define Device/radxa_e52c
  $(Device/rk3582)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := E52C
  DEVICE_DTS := rk3582-radxa-e52c
  UBOOT_DEVICE_NAME := generic-rk3588
  DEVICE_PACKAGES := blkdiscard kmod-button-hotplug kmod-input-adc-keys kmod-r8125
  DEVICE_COMPAT_VERSION := 1.1
  DEVICE_COMPAT_MESSAGE := Network interface names have been changed
endef
TARGET_DEVICES += radxa_e52c

define Device/radxa_rock-2a
  $(Device/rk3528)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 2A
  UBOOT_DEVICE_NAME := rock-2-rk3528
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys
endef
TARGET_DEVICES += radxa_rock-2a

define Device/radxa_rock-2f
  $(Device/rk3528)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 2F
  UBOOT_DEVICE_NAME := rock-2-rk3528
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys
endef
TARGET_DEVICES += radxa_rock-2f

define Device/radxa_rock-3a
  $(Device/rk3568)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 3A
  SUPPORTED_DEVICES := radxa,rock3a
  DEVICE_PACKAGES := kmod-usb-net-cdc-ncm kmod-usb-net-rndis
endef
TARGET_DEVICES += radxa_rock-3a

define Device/radxa_rock-3b
  $(Device/rk3568)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 3B
  DEVICE_PACKAGES := kmod-usb-net-cdc-ncm kmod-usb-net-rndis
endef
TARGET_DEVICES += radxa_rock-3b

define Device/radxa_rock-3c
  $(Device/rk3566)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 3C
  DEVICE_PACKAGES := kmod-usb-net-cdc-ncm kmod-usb-net-rndis
endef
TARGET_DEVICES += radxa_rock-3c

define Device/radxa_rock-4c-plus
  $(Device/rk3399)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 4C+
endef
TARGET_DEVICES += radxa_rock-4c-plus

define Device/radxa_rock-4d
  $(Device/rk3576)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 4D
endef
TARGET_DEVICES += radxa_rock-4d

define Device/radxa_rock-4se
  $(Device/rk3399)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 4SE
endef
TARGET_DEVICES += radxa_rock-4se

define Device/radxa_rock-5-itx
  $(Device/rk3588)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 5 ITX/ITX+
  DEVICE_PACKAGES := blkdiscard block-mount kmod-ata-ahci kmod-button-hotplug \
	kmod-hwmon-pwmfan kmod-input-adc-keys kmod-nvme kmod-r8125 kmod-rtw89-8852be wpad-openssl
endef
TARGET_DEVICES += radxa_rock-5-itx

define Device/radxa_rock-5a
  $(Device/rk3588s)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 5A
  UBOOT_DEVICE_NAME := rock5a-rk3588s
  DEVICE_PACKAGES := blkdiscard block-mount kmod-ata-ahci kmod-hwmon-pwmfan kmod-nvme kmod-r8125 kmod-rtw89-8852be wpad-openssl
endef
TARGET_DEVICES += radxa_rock-5a

define Device/radxa_rock-5b
  $(Device/rk3588)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 5B
  UBOOT_DEVICE_NAME := rock5b-rk3588
  DEVICE_PACKAGES := blkdiscard block-mount kmod-hwmon-pwmfan kmod-nvme kmod-r8125 kmod-rtw89-8852be wpad-openssl
endef
TARGET_DEVICES += radxa_rock-5b

define Device/radxa_rock-5b-plus
  $(Device/rk3588)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 5B+
  DEVICE_DTS := rk3588-rock-5b-plus
  UBOOT_DEVICE_NAME := generic-rk3588
  DEVICE_PACKAGES := blkdiscard block-mount kmod-hwmon-pwmfan kmod-nvme kmod-r8125 kmod-rtw89-8852be wpad-openssl
endef
TARGET_DEVICES += radxa_rock-5b-plus

define Device/radxa_rock-5c
  $(Device/rk3588s)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 5C/5C Lite
  DEVICE_PACKAGES := blkdiscard block-mount kmod-ata-ahci kmod-hwmon-pwmfan kmod-nvme kmod-r8125
endef
TARGET_DEVICES += radxa_rock-5c

define Device/radxa_rock-5t
  $(Device/rk3588)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK 5T
  DEVICE_DTS := rk3588-rock-5t
  UBOOT_DEVICE_NAME := generic-rk3588
  DEVICE_PACKAGES := blkdiscard block-mount iwlwifi-firmware-ax210 kmod-hwmon-pwmfan kmod-iwlwifi kmod-nvme kmod-r8125 wpad-openssl
endef
TARGET_DEVICES += radxa_rock-5t

define Device/radxa_rock-pi-4a
  $(Device/rk3399)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK Pi 4A
  SUPPORTED_DEVICES := radxa,rockpi4a radxa,rockpi4
  UBOOT_DEVICE_NAME := rock-pi-4-rk3399
  DEVICE_PACKAGES := kmod-brcmfmac wpad-openssl \
	brcmfmac-firmware-43456-sdio brcmfmac-nvram-43456-sdio
endef
TARGET_DEVICES += radxa_rock-pi-4a

define Device/radxa_rock-pi-e
  $(Device/rk3328)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK Pi E
  DEVICE_ALT0_VENDOR := Radxa
  DEVICE_ALT0_MODEL := ROCK Pi E v3.0
  SUPPORTED_DEVICES := radxa,rockpi-e
  DEVICE_PACKAGES := kmod-button-hotplug kmod-input-adc-keys kmod-rtw88-8723du kmod-rtw88-8821cu \
	kmod-usb-net-cdc-ncm kmod-usb-net-rndis wpad-openssl
endef
TARGET_DEVICES += radxa_rock-pi-e

define Device/radxa_rock-pi-s
  $(Device/rk3308)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ROCK Pi S
  SUPPORTED_DEVICES := radxa,rockpis
  BOOT_SCRIPT := rock-pi-s
  DEVICE_PACKAGES := kmod-rtw88-8723ds kmod-usb-net-cdc-ncm kmod-usb-net-rndis wpad-openssl
endef
TARGET_DEVICES += radxa_rock-pi-s

define Device/radxa_zero-3e
  $(Device/rk3566)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ZERO 3E
  DEVICE_DTS := rk3566-radxa-zero-3e
  UBOOT_DEVICE_NAME := radxa-zero-3-rk3566
  DEVICE_PACKAGES := kmod-usb-net-cdc-ncm kmod-usb-net-rndis
endef
TARGET_DEVICES += radxa_zero-3e

define Device/radxa_zero-3w
  $(Device/rk3566)
  DEVICE_VENDOR := Radxa
  DEVICE_MODEL := ZERO 3W
  DEVICE_DTS := rk3566-radxa-zero-3w
  UBOOT_DEVICE_NAME := radxa-zero-3-rk3566
  DEVICE_PACKAGES := kmod-usb-net-cdc-ncm kmod-usb-net-rndis
endef
TARGET_DEVICES += radxa_zero-3w

define Device/sinovoip_bpi-r2-pro
  $(Device/rk3568)
  DEVICE_VENDOR := Bananapi
  DEVICE_MODEL := BPi-R2 Pro
  SUPPORTED_DEVICES := sinovoip,rk3568-bpi-r2pro
  DEVICE_PACKAGES := kmod-ata-ahci-dwc
endef
TARGET_DEVICES += sinovoip_bpi-r2-pro

define Device/widora_mangopi-m28c
  $(Device/rk3528)
  DEVICE_VENDOR := Widora
  DEVICE_MODEL := MangoPi M28C
  DEVICE_PACKAGES := kmod-aic8800-sdio wpad-openssl kmod-hwmon-pwmfan
endef
TARGET_DEVICES += widora_mangopi-m28c

define Device/widora_mangopi-m28k
  $(Device/rk3528)
  DEVICE_VENDOR := Widora
  DEVICE_MODEL := MangoPi M28K
  DEVICE_PACKAGES := kmod-aic8800-sdio wpad-openssl kmod-r8169
endef
TARGET_DEVICES += widora_mangopi-m28k

define Device/xunlong_orangepi-5
  $(Device/rk3588s)
  DEVICE_VENDOR := Xunlong
  DEVICE_MODEL := Orange Pi 5
endef
TARGET_DEVICES += xunlong_orangepi-5

define Device/xunlong_orangepi-5-plus
  $(Device/rk3588)
  DEVICE_VENDOR := Xunlong
  DEVICE_MODEL := Orange Pi 5 Plus
  DEVICE_PACKAGES := kmod-r8125
endef
TARGET_DEVICES += xunlong_orangepi-5-plus

define Device/xunlong_orangepi-r1-plus
  $(Device/rk3328)
  DEVICE_VENDOR := Xunlong
  DEVICE_MODEL := Orange Pi R1 Plus
  DEVICE_PACKAGES := kmod-usb-net-rtl8152
endef
TARGET_DEVICES += xunlong_orangepi-r1-plus

define Device/xunlong_orangepi-r1-plus-lts
  $(Device/rk3328)
  DEVICE_VENDOR := Xunlong
  DEVICE_MODEL := Orange Pi R1 Plus LTS
  DEVICE_PACKAGES := kmod-usb-net-rtl8152
endef
TARGET_DEVICES += xunlong_orangepi-r1-plus-lts

define Device/nsy_g68-plus
  $(Device/rk3568)
  DEVICE_VENDOR := NSY
  DEVICE_MODEL := G68 Plus
  DEVICE_DTS := rk3568-nsy-g68-plus
  SUPPORTED_DEVICES := nsy,g68-plus
  DEVICE_PACKAGES := kmod-dsa-realtek kmod-dsa-rtl8365mb kmod-mt7915e kmod-mt7916-firmware wpad
  UBOOT_DEVICE_NAME := nsy-g68-plus-rk3568
endef
TARGET_DEVICES += nsy_g68-plus
