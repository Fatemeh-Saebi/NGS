bash
#!/bin/bash
# Quality control of trimmed reads (FastQC + MultiQC)
set -euo pipefail

mkdir -p results/fastqc_post results/multiqc_post logs

echo "Running FastQC on trimmed reads..."
fastqc -o results/fastqc_post results/*.trim.fastq.gz > logs/fastqc_post.log 2>&1

echo "Running MultiQC..."
multiqc results/fastqc_post -o results/multiqc_post > logs/multiqc_post.log 2>&1

echo "Post-trimming quality control completed!"
