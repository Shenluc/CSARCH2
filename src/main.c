#ifndef __USE_MINGW_ANSI_STDIO
#define __USE_MINGW_ANSI_STDIO 1 // need for %zu
#endif

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <windows.h>

#include "kernel.h"

#define RUNS 20

static double now_ms(void) {
    LARGE_INTEGER freq;
    LARGE_INTEGER count;

    QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&count);

    return (double)count.QuadPart * 1000.0 / freq.QuadPart;
}

// Not used for demo.
// static void fill(size_t n, double *a, double *b) {
//     for (size_t i = 0; i < n; i++) {
//         a[i] = (double)rand() / RAND_MAX; // Just use RAND_MAX
//         b[i] = (double)rand() / RAND_MAX;
//     }
// }

static void run(int exp) {
    size_t n = (size_t)1 << exp;

    double *a = malloc(n * sizeof(double));
    double *b = malloc(n * sizeof(double));

    if (!a || !b) {
        printf("Elements (2^%d): out of memory\n\n", exp);

        free(a);
        free(b);

        return;
    }

    // Fill not used. Manually input test cases.
    // double f0 = now_ms();
    // fill(n, a, b);
    // double f1 = now_ms();
    // double fill_ms = f1 - f0;
    n = 5;

    a[0] = 1.5;
    a[1] = 5.2;
    a[2] = 4.5;
    a[3] = 2.4;
    a[4] = 8.5;

    b[0] = 2.1;
    b[1] = 6.5;
    b[2] = 8.3;
    b[3] = 6.5;
    b[4] = 3.5;

    printf("Done loading randoms (2^%d)\n", exp);

    double sdot_c = 0.0;
    double sdot_asm = 0.0;
    double sum_c = 0.0;
    double sum_asm = 0.0;

    for (int i = 0; i < RUNS; i++) {
        double t0 = now_ms();
        dot_c(n, a, b, &sdot_c);
        double t1 = now_ms();
        sum_c += t1 - t0;
    }

    for (int i = 0; i < RUNS; i++) {
        double t0 = now_ms();
        sdot_asm = dot_asm(n, a, b);
        double t1 = now_ms();
        sum_asm += t1 - t0;
    }

    double avg_c = sum_c / RUNS;
    double avg_asm = sum_asm / RUNS;

    // Margin of error at 0.000001
    double diff = fabs(sdot_asm - sdot_c);
    int ok = diff <= 1e-6 * (fabs(sdot_c) + 1.0);

    // printf("Time to Fill:                %.2f ms\n", fill_ms);  // Not used for demo.
    printf("Elements Filled:             %zu (2^%d)\n", n, exp);
    printf("Time to Dot Product (C):     %.4f ms\n", avg_c);
    printf("Time to Dot Product (ASM):   %.4f ms\n", avg_asm);
    printf("Dot Product (C):             %.2f\n", sdot_c);
    printf("Dot Product (ASM):           %.2f\n", sdot_asm);
    printf("The x86-64 kernel output is: %s\n", ok ? "correct" : "incorrect");
    printf("The value of sdot_c is:      %.2f\n", sdot_c);  // Print the actual value of the sdots.
    printf("The value of sdot_asm is:    %.2f\n\n", sdot_asm);

    free(a);
    free(b);
}

int main(void) {
    srand((unsigned)time(NULL));
    const int exps[] = {20, 24, 28};

    for (int i = 0; i < 3; i++) {
        run(exps[i]);
    }

    return 0;
}
