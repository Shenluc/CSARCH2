// CALUPIG, Evan Riley L.
// HIMALA, Tyrese Caesar

#ifndef KERNEL_H
#define KERNEL_H

#include <stddef.h>

// For C
void dot_c(size_t n, const double *a, const double *b, double *sdot);

// For ASM
extern void dot_asm(size_t n, const double *a, const double *b, double *sdot);

#endif
