do_compile:append:pico-imx7() {
	sed -i \
		-e '/^ipaddr=/d' \
		-e '/^serverip=/d' \
		-e '/^m4image=/d' \
		-e '/^m4loadaddr=/d' \
		-e '/^loadm4image=/d' \
		-e '/^mcu=/d' \
		-e '/^netboot=/d' \
		-e '/^netargs=/d' \
		-e '/^uenvcmd=/d' \
		-e '/^image=/d' \
		-e '/^fdt_file=/d' \
		-e '/^nfsroot=/d' \
		"${B}/uEnv.txt"
	cat >> "${B}/uEnv.txt" <<'EOF'
ipaddr=192.168.0.211
serverip=192.168.0.150
nfsroot=/srv/nfsroot-pico-imx7
image=zImage-pico-imx7.bin
fdt_file=imx7d-pico-pi-qca-m4.dtb
m4image=zephyr-pico-imx7-m4.bin
m4loadaddr=0x81800000
loadm4image=tftpboot ${m4loadaddr} ${m4image} && cp.b ${m4loadaddr} ${tcm_addr} ${filesize}
mcu=-m4
netboot=echo Booting from net ...;run netargs;run m4boot;run setfdt;setenv fdt_file ${fdtfile};run netload;bootz ${loadaddr} - ${fdt_addr}
netargs=setenv bootargs console=${console},${baudrate} ${optargs} root=/dev/nfs ip=${ipaddr} nfsroot=${serverip}:${nfsroot},v3,tcp
uenvcmd=run netboot;
EOF
}
