#!/bin/bash
set -e

echo "СБОРКА И ЗАПУСК БЕНЧМАРКА"

echo "Сборка LAGraph..."
python3 scripts/build_spla.py
python3 scripts/build_lagraph.py || true

echo "Запуск бенчмарка..."
cd scripts
python3 benchmark.py --algo=mst --tool=lagraph,spla --num-iterations=5 --csvall=./benchmark_all.csv --csvtool=./benchmark_tool.csv

echo "Success"