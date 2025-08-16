#SPDX-License-Identifier: GPL-2.0

obj-m := simple_rust4linux.o

KDIR ?= kernel
NPROC ?= $(nproc)

default: build

build: prepare
	$(MAKE) -C $(KDIR) M=$(PWD) -j$(NPROC)

clean:
	$(MAKE) -C $(KDIR) M=$(PWD) clean -j $(NPROC)

modules_install: default
	$(MAKE) -C $(KDIR) M=$(PWD) modules_install -j $(NPROC)

check_rust:
	$(MAKE) -C $(KDIR) LLVM=1 rustavailable

prepare: modules_prepare

vmlinux:
	$(MAKE) -C $(KDIR) vmlinux -j 2

modules: vmlinux
	$(MAKE) -C $(KDIR) modules -j $(NPROC)

modules_prepare: modules
	$(MAKE) -C $(KDIR) modules_prepare -j $(NPROC)

.PHONY: default build clean install check_rust modules_prepare
