ARCH = -mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16
CFLAGS = $(ARCH) -DSTM32F4 -Ilibopencm3/include -g -Og -Wall
LDFLAGS = $(ARCH) -Tlinker.ld -nostartfiles --specs=nosys.specs -Llibopencm3/lib -lopencm3_stm32f4

all: firmware.bin
firmware.elf: Src/main.c linker.ld ; arm-none-eabi-gcc $(CFLAGS) Src/main.c -o $@ $(LDFLAGS)
firmware.bin: firmware.elf ; arm-none-eabi-objcopy -O binary $< $@
clean: ; rm -f firmware.elf firmware.bin
