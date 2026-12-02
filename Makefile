CC = gcc
NASM = nasm
CFLAGS = -Wall -Wextra -std=c11 -arch x86_64 -O2

OBJS = obj/main.o obj/kernel_c.o obj/kernel_asm.o
TARGET = bin/dot

$(TARGET): $(OBJS)
	mkdir -p bin
	$(CC) -arch x86_64 $(OBJS) -o $(TARGET) -lm

obj/main.o: src/main.c src/kernel.h
	mkdir -p obj
	$(CC) $(CFLAGS) -c src/main.c -o obj/main.o

obj/kernel_c.o: src/kernel.c src/kernel.h
	mkdir -p obj
	$(CC) $(CFLAGS) -c src/kernel.c -o obj/kernel_c.o

obj/kernel_asm.o: src/kernel.asm
	mkdir -p obj
	$(NASM) -f macho64 --prefix _ src/kernel.asm -o obj/kernel_asm.o

.PHONY: run clean

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf obj bin
