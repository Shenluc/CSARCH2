CC = gcc
NASM = nasm
CFLAGS_COMMON = -Wall -Wextra -std=c11 -D__USE_MINGW_ANSI_STDIO=1
CFLAGS_DEBUG = $(CFLAGS_COMMON) -O0 -g
CFLAGS_RELEASE = $(CFLAGS_COMMON) -O2
NASM_FLAGS = -f win64
LDFLAGS = -lm

DEBUG_BIN = bin/debug/dot.exe
RELEASE_BIN = bin/release/dot.exe

DEBUG_OBJS = obj/debug/main.o obj/debug/kernel_c.o obj/debug/kernel_asm.o
RELEASE_OBJS = obj/release/main.o obj/release/kernel_c.o obj/release/kernel_asm.o

.PHONY: all debug release clean

all: $(RELEASE_BIN) $(DEBUG_BIN)

debug: $(DEBUG_BIN)
	./$(DEBUG_BIN)

release: $(RELEASE_BIN)
	./$(RELEASE_BIN)

$(DEBUG_BIN): $(DEBUG_OBJS)
	mkdir -p bin/debug
	$(CC) $(DEBUG_OBJS) -o $(DEBUG_BIN) $(LDFLAGS)

obj/debug/main.o: src/main.c src/kernel.h
	mkdir -p obj/debug
	$(CC) $(CFLAGS_DEBUG) -c src/main.c -o obj/debug/main.o

obj/debug/kernel_c.o: src/kernel.c src/kernel.h
	mkdir -p obj/debug
	$(CC) $(CFLAGS_DEBUG) -c src/kernel.c -o obj/debug/kernel_c.o

obj/debug/kernel_asm.o: src/kernel.asm
	mkdir -p obj/debug
	$(NASM) $(NASM_FLAGS) src/kernel.asm -o obj/debug/kernel_asm.o

$(RELEASE_BIN): $(RELEASE_OBJS)
	mkdir -p bin/release
	$(CC) $(RELEASE_OBJS) -o $(RELEASE_BIN) $(LDFLAGS)

obj/release/main.o: src/main.c src/kernel.h
	mkdir -p obj/release
	$(CC) $(CFLAGS_RELEASE) -c src/main.c -o obj/release/main.o

obj/release/kernel_c.o: src/kernel.c src/kernel.h
	mkdir -p obj/release
	$(CC) $(CFLAGS_RELEASE) -c src/kernel.c -o obj/release/kernel_c.o

obj/release/kernel_asm.o: src/kernel.asm
	mkdir -p obj/release
	$(NASM) $(NASM_FLAGS) src/kernel.asm -o obj/release/kernel_asm.o

clean:
	rm -rf obj bin
