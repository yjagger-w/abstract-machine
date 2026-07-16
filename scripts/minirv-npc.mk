CROSS_COMPILE := riscv64-unknown-elf-

ARCH_H := arch/riscv.h
AM_SRCS := minirv/npc/start.S minirv/npc/trm.c

MINIRV_COMMON_FLAGS := \
  -specs=/usr/lib/picolibc/riscv64-unknown-elf/picolibc.specs \
  -march=rv32e -mabi=ilp32e -mcmodel=medany -mstrict-align \
  -fno-pic -fno-pie -fno-builtin -ffreestanding \
  -msmall-data-limit=0 -mno-relax

CFLAGS  += $(MINIRV_COMMON_FLAGS) -fdata-sections -ffunction-sections
ASFLAGS += $(MINIRV_COMMON_FLAGS)

LDSCRIPTS += $(AM_HOME)/scripts/minirv-npc.ld
LDFLAGS   += -nostdlib -nostartfiles -Wl,--no-relax \
             -Wl,-m,elf32lriscv -Wl,-e,_start
LINK_WITH_CC := 1

MINIRV_NPC ?= $(abspath $(AM_HOME)/../minirv-npc-difftest/build/am/Vminirv_core)

image: image-dep
	@$(OBJDUMP) -d -M no-aliases $(IMAGE).elf > $(IMAGE).txt
	@cat $(IMAGE).txt
	@python3 $(AM_HOME)/tools/minirv/check-isa.py $(IMAGE).txt
	@echo + OBJCOPY "->" $(IMAGE_REL).bin
	@$(OBJCOPY) -S -O binary $(IMAGE).elf $(IMAGE).bin

run: image
	@$(MAKE) -s -C $(AM_HOME)/../minirv-npc-difftest am-build
	@$(MINIRV_NPC) $(IMAGE).bin
