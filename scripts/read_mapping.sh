

#!/bin/bash

# Create output folders
mkdir -p results/mapping
mkdir -p results/bam
mkdir -p logs

# Reference genome
reference="data/PCC6803.fasta"

# Build BWA index
echo "Indexing reference genome..."

bwa index "$reference"

# Map reads to reference genome
echo "Starting read mapping..."

for file in results/trimmed/*_trimmed.fastq.gz
do
    sample=$(basename "$file" _trimmed.fastq.gz)

    echo "Mapping $sample..."

    bwa mem "$reference" "$file" \
    2> "logs/${sample}_mapping.log" | \
    samtools sort -o "results/bam/${sample}.sorted.bam"

    # Index BAM file
    samtools index "results/bam/${sample}.sorted.bam"

done

echo "Read mapping completed!"
