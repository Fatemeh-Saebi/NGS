#!/bin/bash
set -e

table="../results/mapping_stats.txt"
rows="../results/mapping_rows.tmp"

# Start with an empty temporary file
> "$rows"

for sample in BC3_Synechocystis CM_Synechocystis wt_Synechocystis; do
  echo "${sample} is in process"
  bam="../results/${sample}.sorted.bam"

  # Mapped reads (-c means count)
  total=$(samtools view -c -F 4 -F 2048 "$bam")

  # Reads with MAPQ 30 or higher
  unique=$(samtools view -c -F 4 -F 2048 -q 30 "$bam")

  # Reads with MAPQ lower than 30
  multi=$((total - unique))

  # Average MAPQ (column 5)
  mapq=$(samtools view -F 4 -F 2048 "$bam" | awk '{sum+=$5} END {print sum/NR}')

  # Percentage of the genome covered by at least one read
  coverage=$(samtools coverage "$bam" | awk 'NR>1 {len+=$3; cov+=$5} END {print 100*cov/len}')

  # Average depth of the whole genome
  depth=$(samtools coverage "$bam" | awk 'NR>1 {len+=$3; sum+=$7*$3} END {print sum/len}')

  echo "$sample $total $unique $mapq $multi $coverage $depth" >> "$rows"
done

# Header, then rows sorted by unique reads (column 3), largest first
format="%-20s %-10s %-10s %-10s %-10s %-12s %-10s\n"

printf "$format" Strain Total Unique Avg_MAPQ Multi Coverage_% Depth > "$table"

sort -k3,3nr "$rows" | while read -r strain total unique mapq multi coverage depth; do
  printf "$format" "$strain" "$total" "$unique" "$mapq" "$multi" "$coverage" "$depth"
done >> "$table"

rm "$rows"
cat "$table"
