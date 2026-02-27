#/!bin/bash

INPUT_FASTQ=$1
OUTPUT_DIR=$2

mkdir -p "$OUTPUT_DIR"

BASENAME=$(basename "$INPUT_FASTQ" .fastq.gz)
TRIMMED="$OUTPUT_DIR/${BASENAME}_trimmed.fastq.gz"

JAR="/home/daniel/miniconda3/envs/bioinfo/share/trimmomatic-0.40-0/trimmomatic.jar"

echo "-={ Pre-trimming QC }=-"
fastqc "$INPUT_FASTQ" -o "$OUTPUT_DIR"

echo "-={ Trimming }=-"
java -Xmx8G -jar "$JAR" SE \
	-threads 4 \
	"$INPUT_FASTQ" \
	"$TRIMMED" \
	LEADING:3 TRAILING:3 SLIDINGWINDOW:4:15 MINLEN:36

echo "-={ Post-trimming QC }=-"
fastqc "$TRIMMED" -o "$OUTPUT_DIR"

echo "-={ Done! }=-"
