#!/bin/bash

mkdir -p resultados

echo "--- Compilando os códigos ---"
make clean
make

echo ""
echo "--- Iniciando Benchmarks com PERF ---"

echo "Rodando Base -O0..."
perf stat -r 30 -e cycles,instructions,branches,branch-misses ./multiplicacao_base_O0 > /dev/null 2> resultados/perf_base_O0.txt

echo "Rodando Base -O2..."
perf stat -r 30 -e cycles,instructions,branches,branch-misses ./multiplicacao_base_O2 > /dev/null 2> resultados/perf_base_O2.txt

echo "Rodando Base -O3..."
perf stat -r 30 -e cycles,instructions,branches,branch-misses ./multiplicacao_base_O3 > /dev/null 2> resultados/perf_base_O3.txt

echo "Rodando Base -O3 AVX2..."
perf stat -r 30 -e cycles,instructions,branches,branch-misses ./multiplicacao_base_O3_avx2 > /dev/null 2> resultados/perf_base_O3_avx2.txt

echo ""
echo "--- Iniciando Experimentos com Valgrind (Callgrind) ---"
echo "O valgrind é bem mais lento, aguarde..."
valgrind --tool=callgrind --callgrind-out-file=resultados/callgrind_O0.out ./multiplicacao_base_O0 > /dev/null 2>&1
valgrind --tool=callgrind --callgrind-out-file=resultados/callgrind_O3_avx2.out ./multiplicacao_base_O3_avx2 > /dev/null 2>&1

echo "Anotando saídas do Valgrind..."
callgrind_annotate resultados/callgrind_O0.out > resultados/callgrind_O0_annotated.txt
callgrind_annotate resultados/callgrind_O3_avx2.out > resultados/callgrind_O3_avx2_annotated.txt

echo ""
echo "--- Testes de Tamanhos de Vetor ---"
for size in 8192 65536 1048576; do
    echo "Tamanho $size (Scalar -O3)..."
    perf stat -r 10 -e cycles,instructions ./multiplicacao_tamanhos_scalar $size > /dev/null 2> resultados/perf_tamanho_scalar_${size}.txt
    echo "Tamanho $size (Malloc -O3 AVX2)..."
    perf stat -r 10 -e cycles,instructions ./multiplicacao_tamanhos $size > /dev/null 2> resultados/perf_tamanho_malloc_${size}.txt
    echo "Tamanho $size (Aligned -O3 AVX2)..."
    perf stat -r 10 -e cycles,instructions ./multiplicacao_aligned $size > /dev/null 2> resultados/perf_tamanho_aligned_${size}.txt
done

echo ""
echo "--- Benchmarks finalizados! ---"
echo "Os resultados estão na pasta 'resultados'."
