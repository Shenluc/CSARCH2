#ifndef KERNEL_H
#define KERNEL_H

// Adaptive MinGW boilerplate: must be defined before <stdio.h> for %zu
#ifdef __MINGW32__
#define __USE_MINGW_ANSI_STDIO 1
#endif

#include <stddef.h>

// Adaptive platform timer headers
#ifdef _WIN32
#include <windows.h>
#else
#include <time.h>
#endif

// Adaptive high-res timer: QPC on Windows, C11 timespec_get on POSIX
static inline double now_ms(void) {
#ifdef _WIN32
    LARGE_INTEGER freq;
    LARGE_INTEGER count;

    QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&count);

    return (double)count.QuadPart * 1000.0 / freq.QuadPart;
#else
    struct timespec ts;
    timespec_get(&ts, TIME_UTC); // C11 only

    return (double)ts.tv_sec * 1000.0 + (double)ts.tv_nsec / 1e6;
#endif
}

// For C
void dot_c(size_t n, const double *a, const double *b, double *sdot);

// For ASM
extern void dot_asm(size_t n, const double *a, const double *b, double *sdot);

#endif
