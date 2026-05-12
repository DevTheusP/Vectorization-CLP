#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    if (argc != 2) {
        printf("Uso: %s <tamanho_vetor>\n", argv[0]);
        return 1;
    }
    
    int N = atoi(argv[1]);
    if (N <= 0) return 1;

    long long REPETITIONS = 1000000000LL / N;
    if (REPETITIONS < 10) REPETITIONS = 10;

    int *a = (int *)malloc(N * sizeof(int));
    int *b = (int *)malloc(N * sizeof(int));
    int *c = (int *)malloc(N * sizeof(int));

    if (!a || !b || !c) {
        printf("Falha na alocação\n");
        return 1;
    }

    for (int i = 0; i < N; i++) {
        a[i] = i;
        b[i] = 2 * i;
    }

    for (long long r = 0; r < REPETITIONS; r++) {
        for (int i = 0; i < N; i++) {
            c[i] = a[i] * b[i];
        }
        // Barreira para impedir que o GCC com -O3 apague o laço
        __asm__ volatile ("" : : "r" (c) : "memory");
    }

    printf("c[10] = %d \n", c[10]);

    free(a);
    free(b);
    free(c);

    return 0;
}
