CC = gcc
NASM = nasm
CFLAGS_BASE = -Wall -Wextra -std=c11 -O2

# Adaptive OS boilerplate: pick NASM object format, arch flags, and binary name
ifeq ($(OS),Windows_NT)
	# Windows (x64)
	NASM_FLAGS = -f win64
	ARCH =
	LDFLAGS = -lm
	TARGET = bin/dot.exe
else
	UNAME := $(shell uname -s)
	TARGET = bin/dot
	ifeq ($(UNAME),Darwin)
		# macOS: force x86_64 and Mach-O leading underscore prefix
		NASM_FLAGS = -f macho64 --prefix _
		ARCH = -arch x86_64
		LDFLAGS = -lm
	else
		# Linux: ELF64 and non-executable stack flag for ld
		NASM_FLAGS = -f elf64
		ARCH =
		LDFLAGS = -lm -Wl,-z,noexecstack
	endif
endif

CFLAGS = $(CFLAGS_BASE) $(ARCH)
OBJS = obj/main.o obj/kernel_c.o obj/kernel_asm.o

$(TARGET): $(OBJS)
	mkdir -p bin
	$(CC) $(ARCH) $(OBJS) -o $(TARGET) $(LDFLAGS)

obj/main.o: src/main.c src/kernel.h
	mkdir -p obj
	$(CC) $(CFLAGS) -c src/main.c -o obj/main.o

obj/kernel_c.o: src/kernel.c src/kernel.h
	mkdir -p obj
	$(CC) $(CFLAGS) -c src/kernel.c -o obj/kernel_c.o

obj/kernel_asm.o: src/kernel.asm
	mkdir -p obj
	$(NASM) $(NASM_FLAGS) src/kernel.asm -o obj/kernel_asm.o

.PHONY: run clean

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf obj bin
