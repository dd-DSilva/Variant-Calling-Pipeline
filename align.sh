#!/bin/bash
set -euo pipefail

INPUT_FASTQ=$1

INPUT_DIR=results/qc
OUTPUT_DIR=results/aligned

mkdir -p "${OUTPUT_DIR}"

BASENAME=$(basename "${INPUT_FASTQ}" _trimmed.fastq.gz)

echo "-={ Aligning }=-"
pbmm2 align --preset HIFI \
    reference.mmi \
    "${INPUT_DIR}/${BASENAME}_trimmed.fastq.gz" \
    "${OUTPUT_DIR}/${BASENAME}.bam"

echo "-={ Sorting }=-"
samtools sort -@ 4 \
    "${OUTPUT_DIR}/${BASENAME}.bam" \
    -o "${OUTPUT_DIR}/${BASENAME}_sorted.bam"

echo "-={ Indexing }=-"
samtools index "${OUTPUT_DIR}/${BASENAME}_sorted.bam"

echo "-={ Done! }=-"
