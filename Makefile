GW_SH  = /home/douglas/Gowin/Gowin_V1.9.12.01_linux/IDE/bin/gw_sh
BOARD  = tangprimer25k
FS     = impl/pnr/pmod_vga.fs

all: build

build:
	$(GW_SH) build.tcl

program:
	openFPGALoader --board $(BOARD) $(FS)

clean:
	rm -rf impl

.PHONY: all build program clean
