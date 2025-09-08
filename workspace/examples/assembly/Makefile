ASM = nasm
LD = ld
ASMFLAGS = -f elf32
LDFLAGS = -m elf_i386
TARGET = hello
SOURCE = hello.asm

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(ASM) $(ASMFLAGS) -o $(TARGET).o $(SOURCE)
	$(LD) $(LDFLAGS) -o $(TARGET) $(TARGET).o

clean:
	rm -f $(TARGET) $(TARGET).o

run: $(TARGET)
	./$(TARGET)

.PHONY: all clean run
