CC = gcc
CFLAGS_WARN = -Wall -Wextra -g

all: base tamanhos aligned melhorada assembly

base:
	$(CC) $(CFLAGS_WARN) -O0 multiplicacao_base.c -o multiplicacao_base_O0
	$(CC) $(CFLAGS_WARN) -O2 multiplicacao_base.c -o multiplicacao_base_O2
	$(CC) $(CFLAGS_WARN) -O3 multiplicacao_base.c -o multiplicacao_base_O3
	$(CC) $(CFLAGS_WARN) -O3 -mavx2 multiplicacao_base.c -o multiplicacao_base_O3_avx2

tamanhos:
	$(CC) $(CFLAGS_WARN) -O3 multiplicacao_tamanhos.c -o multiplicacao_tamanhos_scalar
	$(CC) $(CFLAGS_WARN) -O3 -mavx2 multiplicacao_tamanhos.c -o multiplicacao_tamanhos

aligned:
	$(CC) $(CFLAGS_WARN) -O3 -mavx2 multiplicacao_aligned.c -o multiplicacao_aligned

melhorada:
	$(CC) $(CFLAGS_WARN) -O3 -mavx2 multiplicacao_melhorada.c -o multiplicacao_melhorada

assembly:
	$(CC) -O0 -S -masm=intel multiplicacao_base.c -o multiplicacao_base_O0.s
	$(CC) -O2 -S -masm=intel multiplicacao_base.c -o multiplicacao_base_O2.s
	$(CC) -O3 -S -masm=intel multiplicacao_base.c -o multiplicacao_base_O3.s
	$(CC) -O3 -mavx2 -fopt-info-vec-optimized -S -masm=intel multiplicacao_base.c -o multiplicacao_base_O3_avx2.s

clean:
	rm -f multiplicacao_base_* multiplicacao_tamanhos multiplicacao_aligned *.s
