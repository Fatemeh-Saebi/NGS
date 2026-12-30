#!/bin/bash
set -e   # stop if any command fails

REF="../pcc6803.genome.fasta"
mkdir -p ../results ../logs

# 1. Index the reference genome (only once)
bwa index "$REF"

for sample in BC3_Synechocystis CM_Synechocystis wt_Synechocystis; do
    echo "$sample in process"

    # 2. Map reads -> SAM
    bwa mem "$REF" "../results/trimmed/${sample}_trimmed.fastq.gz" \
        > "../results/${sample}.sam" 2> "../logs/${sample}_bwa.log"

    # 3. Sort SAM -> BAM
    samtools sort -o "../results/${sample}.sorted.bam" "../results/${sample}.sam"

    # 4. Index BAM
    samtools index "../results/${sample}.sorted.bam"

    # 5. Remove the large SAM file
    rm "../results/${sample}.sam"
done

echo "Read mapping completed!"
