FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV WINEDEBUG=-all
ENV WINEARCH=win64
ENV WINESERVER=/usr/lib/wine/wineserver64
ENV PATH="/usr/lib/wine:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        nasm \
        gcc-mingw-w64-x86-64 \
        mingw-w64-x86-64-dev \
        wine64 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY src ./src

RUN mkdir -p obj/debug obj/release bin/debug bin/release \
    && nasm -f win64 src/kernel.asm -o obj/debug/kernel_asm.o \
    && x86_64-w64-mingw32-gcc \
        -m64 \
        -Wall \
        -Wextra \
        -std=c11 \
        -D__USE_MINGW_ANSI_STDIO=1 \
        -O0 \
        -g \
        -c src/main.c \
        -o obj/debug/main.o \
    && x86_64-w64-mingw32-gcc \
        -m64 \
        -Wall \
        -Wextra \
        -std=c11 \
        -D__USE_MINGW_ANSI_STDIO=1 \
        -O0 \
        -g \
        -c src/kernel.c \
        -o obj/debug/kernel_c.o \
    && x86_64-w64-mingw32-gcc \
        obj/debug/main.o \
        obj/debug/kernel_c.o \
        obj/debug/kernel_asm.o \
        -o bin/debug/dot.exe \
        -m64 \
        -static \
        -lm \
    && nasm -f win64 src/kernel.asm -o obj/release/kernel_asm.o \
    && x86_64-w64-mingw32-gcc \
        -m64 \
        -Wall \
        -Wextra \
        -std=c11 \
        -D__USE_MINGW_ANSI_STDIO=1 \
        -O2 \
        -c src/main.c \
        -o obj/release/main.o \
    && x86_64-w64-mingw32-gcc \
        -m64 \
        -Wall \
        -Wextra \
        -std=c11 \
        -D__USE_MINGW_ANSI_STDIO=1 \
        -O2 \
        -c src/kernel.c \
        -o obj/release/kernel_c.o \
    && x86_64-w64-mingw32-gcc \
        obj/release/main.o \
        obj/release/kernel_c.o \
        obj/release/kernel_asm.o \
        -o bin/release/dot.exe \
        -m64 \
        -static \
        -lm

RUN wine64 cmd /c exit 0

CMD ["sh", "-c", "for m in debug release; do echo [$m]; wine64 bin/$m/dot.exe || exit 1; done"]
