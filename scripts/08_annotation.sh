#!/bin/bash
set -euo pipefail
#run from the script

GFF="../Syn6803TSS.gff"          # check this path
BCF="../results/filtered_calls.bcf"
SNPS="../results/snps_no_missing.vcf"
ALL="../results/filtered_calls.vcf"
TOP="../results/top_variant.vcf"

# 1. SNPs without missing genotypes
vcftools --bcf "$BCF" --remove-indels --max-missing-count 0 \
    --recode --recode-INFO-all --stdout > "$SNPS"
echo "SNPs without missing genotypes: $(grep -vc '^#' "$SNPS")"

# 2. Variant with the highest QUAL (column 6)
grep '^#' "$SNPS" > "$TOP"
grep -v '^#' "$SNPS" | sort -k6,6gr | awk 'NR==1' >> "$TOP"
grep -v '^##' "$TOP"

# 3. Gene and coding sequence lines from the annotation
awk -F'\t' '$3=="gene"' "$GFF" > ../results/genes.gff
awk -F'\t' '$3=="CDS"'  "$GFF" > ../results/cds.gff

# 4. Gene containing the top variant
echo "Gene of the top variant:"
bedtools intersect -a ../results/genes.gff -b "$TOP" -u

# 5. Genes containing any filtered variant (SNPs and indels)
bcftools view "$BCF" -o "$ALL"
bedtools intersect -a ../results/genes.gff -b "$ALL" -u > ../results/genes_with_variants.gff
echo "Genes with variants: $(wc -l < ../results/genes_with_variants.gff)"

# 6. Oxidases among them
echo "Oxidases with variants:"
bedtools intersect -a ../results/cds.gff -b "$ALL" -u | grep -i "oxidase" || echo "none found"
