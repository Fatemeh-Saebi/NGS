#!/bin/bash
set -euo pipefail
shopt -s nullglob

REF="synechocystis/pcc6803.genome.fasta"
mkdir -p results/mapping logs

bwa index "$REF"

for fq in results/trimmed/*_trimmed.fastq.gz; do
    sample=$(basename "$fq" _trimmed.fastq.gz)
    bam="results/mapping/${sample}.sorted.bam"

    echo "${sample} in process"
    bwa mem "$REF" "$fq" 2> "logs/${sample}_bwa.log" \
        | samtools sort -o "$bam" -
    samtools index "$bam"
done
