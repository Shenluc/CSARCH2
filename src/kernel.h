#ifndef KERNEL_H
#define KERNEL_H

// Adaptive MinGW boilerplate: must be defined before <stdio.h> for %zu
#ifdef __MINGW32__
#define __USE_MINGW_ANSI_STDIO 1
#endif

#include <stddef.h>

// For C
void dot_c(size_t n, const double *a, const double *b, double *sdot);

// For ASM
extern void dot_asm(size_t n, const double *a, const double *b, double *sdot);

#endif
