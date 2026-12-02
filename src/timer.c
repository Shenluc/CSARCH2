#include "timer.h"

#ifdef _WIN32
#include <windows.h>

double now_ms(void) {
    LARGE_INTEGER freq;
    LARGE_INTEGER count;
    QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&count);
    return (double)count.QuadPart * 1000.0 / freq.QuadPart;
}
#else
#include <time.h>

double now_ms(void) {
    struct timespec ts;
    timespec_get(&ts, TIME_UTC); // C11 only

    return (double)ts.tv_sec * 1000.0 + (double)ts.tv_nsec / 1e6;
}
#endif
