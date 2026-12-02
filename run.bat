:: CALUPIG, Evan Riley L.
:: HIMALA, Tyrese Caesar

@echo off
setlocal

if exist "C:\Program Files (x86)\Embarcadero\Dev-Cpp\TDM-GCC-64\bin\gcc.exe" set "PATH=C:\Program Files (x86)\Embarcadero\Dev-Cpp\TDM-GCC-64\bin;%PATH%"

set CC=gcc
set NASM=nasm
set CFLAGS_COMMON=-m64 -Wall -Wextra -std=c11 -D__USE_MINGW_ANSI_STDIO=1
set CFLAGS_DEBUG=%CFLAGS_COMMON% -O0 -g
set CFLAGS_RELEASE=%CFLAGS_COMMON% -O2
set NASM_FLAGS=-f win64
set LDFLAGS=-m64 -lm

if exist obj rmdir /s /q obj
if exist bin rmdir /s /q bin

mkdir obj\debug || exit /b 1
mkdir obj\release || exit /b 1
mkdir bin\debug || exit /b 1
mkdir bin\release || exit /b 1

echo ========================================
echo Building Debug...
echo ========================================
%NASM% %NASM_FLAGS% src\kernel.asm -o obj\debug\kernel_asm.o || exit /b 1
%CC% %CFLAGS_DEBUG% -c src\main.c -o obj\debug\main.o || exit /b 1
%CC% %CFLAGS_DEBUG% -c src\kernel.c -o obj\debug\kernel_c.o || exit /b 1
%CC% obj\debug\main.o obj\debug\kernel_c.o obj\debug\kernel_asm.o -o bin\debug\dot.exe %LDFLAGS% || exit /b 1

echo.
echo ========================================
echo Running Debug...
echo ========================================
bin\debug\dot.exe || exit /b 1

echo ========================================
echo Building Release...
echo ========================================
%NASM% %NASM_FLAGS% src\kernel.asm -o obj\release\kernel_asm.o || exit /b 1
%CC% %CFLAGS_RELEASE% -c src\main.c -o obj\release\main.o || exit /b 1
%CC% %CFLAGS_RELEASE% -c src\kernel.c -o obj\release\kernel_c.o || exit /b 1
%CC% obj\release\main.o obj\release\kernel_c.o obj\release\kernel_asm.o -o bin\release\dot.exe %LDFLAGS% || exit /b 1

echo.
echo ========================================
echo Running Release...
echo ========================================
bin\release\dot.exe || exit /b 1

endlocal
