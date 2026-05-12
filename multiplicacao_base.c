#include <stdio.h>
#define N 1024

int main(void) {
    int a[N], b[N], c[N];

    for (int i = 0; i < N; i++) {
        a[i] = i;
        b[i] = 2 * i;
    }

    for (int i = 0; i < N; i++) {
        c[i] = a[i] * b[i];
    }

    printf("c[10] = %d \n", c[10]);
    return 0;
}
