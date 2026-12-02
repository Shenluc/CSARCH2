#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#include "kernel.h"

#define RUNS 20

static double now_ms(void) {
    struct timespec ts;
    timespec_get(&ts, TIME_UTC);

    return (double)ts.tv_sec * 1000.0 + (double)ts.tv_nsec / 1e6;
}

static void fill(size_t n, double *a, double *b) {
    for (size_t i = 0; i < n; i++) {
        a[i] = (double)rand() / RAND_MAX;
        b[i] = (double)rand() / RAND_MAX;
    }
}

static void run(int exp) {
    size_t n = (size_t)1 << exp;

    double *a = malloc(n * sizeof(double));
    double *b = malloc(n * sizeof(double));

    if (!a || !b) {
        printf("n = 2^%d: out of memory\n\n", exp);

        free(a);
        free(b);

        return;
    }

    fill(n, a, b);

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
        dot_asm(n, a, b, &sdot_asm);
        double t1 = now_ms();
        sum_asm += t1 - t0;
    }

    double avg_c = sum_c / RUNS;
    double avg_asm = sum_asm / RUNS;

    double diff = fabs(sdot_asm - sdot_c);
    int ok = diff <= 1e-6 * (fabs(sdot_c) + 1.0);

    printf("n = 2^%d (%llu)\n", exp, (unsigned long long)n);
    printf("  C   sdot: %.6f\n", sdot_c);
    printf("  ASM sdot: %.6f\n", sdot_asm);
    printf("  C   avg : %.4f ms\n", avg_c);
    printf("  ASM avg : %.4f ms\n", avg_asm);
    printf(
        "  Check   : The x86-64 kernel output is %s\n\n",
        ok ? "correct" : "INCORRECT"
    );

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
