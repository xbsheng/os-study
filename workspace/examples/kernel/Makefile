ASM = nasm
QEMU = qemu-system-i386
ASMFLAGS = -f bin
TARGET = boot.bin
SOURCE = boot.asm

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(ASM) $(ASMFLAGS) -o $(TARGET) $(SOURCE)

run: $(TARGET)
	$(QEMU) -fda $(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all run clean
