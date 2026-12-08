setenv bootargs "console=ttyS0,115200 earlycon=sbi root=PARTLABEL=rootfs rootwait rw"
mmc dev 1
mmc rescan
if fatload mmc 1:1 0x30000000 uImage; then
	bootm 0x30000000
fi
mmc dev 0
mmc rescan
if fatload mmc 0:1 0x30000000 uImage; then
	bootm 0x30000000
fi
echo "No bootable image found on mmc 1:1 (SD) or mmc 0:1 (eMMC)"