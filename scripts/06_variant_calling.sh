#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"    # run from the script's folder

REF="../pcc6803.genome.fasta"

# 1. Call variants in the 3 strains (haploid genome)
bcftools mpileup -f "$REF" -Ou \
    ../results/BC3_Synechocystis.sorted.bam \
    ../results/wt_Synechocystis.sorted.bam \
    ../results/CM_Synechocystis.sorted.bam \
  | bcftools call --ploidy 1 -mv -Ob -o ../results/calls.bcf

# 2. Keep variants with QUAL >= 30
bcftools filter -i 'QUAL>=30' ../results/calls.bcf -Ob -o ../results/filtered_calls.bcf

# 3. Save the tool version (reproducibility)
bcftools --version > ../results/bcftools_version.txt

echo "Variant calling is completed"
