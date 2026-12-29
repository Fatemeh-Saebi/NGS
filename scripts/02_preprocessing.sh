#!/bin/bash
# Preprocessing: Clumpify (dedup) -> Cutadapt (optional) -> Trimmomatic
set -euo pipefail
shopt -s nullglob

# Set the adapter only if it is confirmed for your library
ADAPTER=""

mkdir -p results/dedup results/cutadapt results/trimmed logs

echo "Starting read preprocessing..."

for file in data/*.fastq data/*.fastq.gz; do
    filename=$(basename "$file")
    sample=${filename%.gz}
    sample=${sample%.fastq}

    echo "Processing ${sample}..."

    # 1. Remove exact duplicates
    dedup="results/dedup/${sample}_dedup.fastq.gz"
    clumpify.sh in="$file" out="$dedup" dedupe subs=0 \
        > "logs/${sample}_clumpify.log" 2>&1
    input="$dedup"

    # 2. Remove adapters (optional)
    if [ -n "$ADAPTER" ]; then
        cut="results/cutadapt/${sample}_cutadapt.fastq.gz"
        cutadapt -a "$ADAPTER" -O 5 -o "$cut" "$input" \
            > "logs/${sample}_cutadapt.log" 2>&1
        input="$cut"
    fi

    # 3. Quality trimming
    trimmomatic SE -threads 4 -phred33 \
        "$input" \
        "results/trimmed/${sample}_trimmed.fastq.gz" \
        SLIDINGWINDOW:4:18 MINLEN:60 \
        > "logs/${sample}_trimmomatic.log" 2>&1
done

echo "Preprocessing completed!"
