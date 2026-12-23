

#!/bin/bash

# Create output folders
mkdir -p results/trimmed
mkdir -p logs

# Run Trimmomatic
echo "Starting read preprocessing..."

for file in data/*.fastq data/*.fastq.gz
do
    if [ -f "$file" ]; then

        filename=$(basename "$file")
        sample=${filename%.fastq.gz}
        sample=${sample%.fastq}

        echo "Processing $sample..."

        trimmomatic SE -threads 4 \
        "$file" \
        "results/trimmed/${sample}_trimmed.fastq.gz" \
        SLIDINGWINDOW:4:18 MINLEN:70 \
        > "logs/${sample}_trimmomatic.log" 2>&1

    fi
done

echo "Preprocessing completed!"
