#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    if (argc != 2) {
        printf("Uso: %s <tamanho_vetor>\n", argv[0]);
        return 1;
    }
    
    int N = atoi(argv[1]);
    if (N <= 0) return 1;

    int *a = (int *)aligned_alloc(32, N * sizeof(int));
    int *b = (int *)aligned_alloc(32, N * sizeof(int));
    int *c = (int *)aligned_alloc(32, N * sizeof(int));

    if (!a || !b || !c) {
        printf("Falha na alocação\n");
        return 1;
    }

    for (int i = 0; i < N; i++) {
        a[i] = i;
        b[i] = 2 * i;
    }

    for (int i = 0; i < N; i++) {
        c[i] = a[i] * b[i];
    }

    printf("c[10] = %d \n", c[10]);

    free(a);
    free(b);
    free(c);

    return 0;
}
