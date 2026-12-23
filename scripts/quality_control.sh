

#!/bin/bash

# Create output folders
mkdir -p results/fastqc_raw
mkdir -p results/multiqc_raw

# Run FastQC
echo "Running FastQC..."

fastqc data/*.fastq* -o results/fastqc_raw

# Run MultiQC
echo "Running MultiQC..."

multiqc results/fastqc_raw -o results/multiqc_raw

echo "Quality control completed!"
