#!/bin/bash
set -euo pipefail
shopt -s nullglob

table="results/mapping/mapping_stats.tsv"
rows=""

for bam in results/mapping/*.sorted.bam; do
    sample=$(basename "$bam" .sorted.bam)

    mappings=$(samtools view -c -F 4 "$bam")

    reads=$(samtools view -F 2308 "$bam" | awk '
        {n++; q+=$5; if ($5==0) m++}
        END {printf "%d\t%d\t%d\t%.2f", n, n-m, m, (n ? q/n : 0)}')

    cov=$(samtools coverage "$bam" | awk '
        !/^#/ {len+=$3; covered+=$5; depth+=$7*$3}
        END {printf "%.2f\t%.2f", 100*covered/len, depth/len}')

    rows+="${sample}\t${mappings}\t${reads}\t${cov}\n"
done

{
    printf "Strain\tMappings\tMapped_reads\tUnique\tMulti\tAvg_MAPQ\tCoverage_pct\tMean_depth\n"
    printf "%b" "$rows" | sort -t $'\t' -k4,4nr
} > "$table"

column -t "$table"
