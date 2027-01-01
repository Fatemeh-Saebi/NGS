#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

bcf="../results/filtered_calls.bcf"
snps="../results/snps_no_missing.vcf"

echo "SNPs:         $(bcftools view -H -v snps "$bcf" | wc -l)"
echo "Indels:       $(bcftools view -H -v indels "$bcf" | wc -l)"
echo "Multiallelic: $(bcftools view -H -m3 "$bcf" | wc -l)"

# Variants with the alternative allele in 1, 2 or 3 strains
for n in 1 2 3; do
    echo "ALT in $n strain(s): $(bcftools view -H -i "N_PASS(GT=\"alt\")==$n" "$bcf" | wc -l)"
done

# Number of ALT variants in each strain
for sample in $(bcftools query -l "$bcf"); do
    count=$(bcftools view -s "$sample" -Ou "$bcf" | bcftools view -H -i 'GT="alt"' | wc -l)
    echo "$sample: $count"
done

# SNPs without missing genotypes
vcftools --bcf "$bcf" --remove-indels --max-missing-count 0 \
    --recode --recode-INFO-all --stdout > "$snps"
echo "SNPs without missing genotypes: $(grep -vc '^#' "$snps")"

# Variant with the highest QUAL (column 6), with the column names
grep '^#' "$snps" > ../results/top_variant.vcf
grep -v '^#' "$snps" | sort -k6,6gr | awk 'NR==1' >> ../results/top_variant.vcf
