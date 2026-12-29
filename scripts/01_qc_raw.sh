#!/bin/bash
# Quality control of raw reads (FastQC + MultiQC)
set -euo pipefail

mkdir -p results/fastqc_raw results/multiqc_raw logs

echo "Running FastQC on raw reads..."
fastqc -o results/fastqc_raw data/*.fastq* > logs/fastqc_raw.log 2>&1

echo "Running MultiQC..."
multiqc results/fastqc_raw -o results/multiqc_raw > logs/multiqc_raw.log 2>&1

echo "Raw quality control completed!"
