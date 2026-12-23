# NGS

# Whole-Genome Sequencing Analysis of Three *Synechocystis* Strains

## Project Overview

This project focuses on the quality control, preprocessing, read mapping, and variant calling of whole-genome sequencing data from three *Synechocystis* strains: WT, BC3, and CM.

The reads are mapped against the *Synechocystis* sp. PCC 6803 reference genome to identify genetic variations between the strains, including potential differences in genes related to respiratory terminal oxidases (RTOs).

## Workflow

1. **Quality Control:** Assess raw sequencing reads using FastQC and MultiQC.
2. **Read Preprocessing:** Evaluate and remove adapter sequences and low-quality bases where necessary.
3. **Read Mapping:** Align processed reads to the PCC 6803 reference genome using BWA-MEM.
4. **Variant Calling:** Identify and filter SNPs and indels using BCFtools.
5. **Variant Analysis:** Filter variants and compare genetic differences between the three strains using VCFtools.
6. **Visualization and Annotation:** Inspect selected variants using SAMtools and identify overlapping genes using BEDtools.

## Tools

- FastQC and MultiQC
- Trimmomatic and Cutadapt
- BWA-MEM
- SAMtools
- BCFtools
- VCFtools
- BEDtools
- IGV

## Installation and Environment Setup

This project uses Conda to manage bioinformatics tools and their dependencies in an isolated environment.

The project includes an `environment.yml` file that specifies the environment name, Conda channels, and required software packages.

The environment is named `ngs` and currently includes:

- **FastQC:** Quality control of raw sequencing reads.
- **MultiQC:** Aggregation and visualization of quality control reports.

### 1. Environment Configuration

The `environment.yml` file contains the following configuration:

```yaml
name: ngs

channels:
  - conda-forge
  - bioconda

dependencies:
  - fastqc
  - multiqc
  - trimmomatic
  - bwa
  - samtools
```

Here, `name: ngs` defines the name of the Conda environment. This is the name used in the activation command.

### 2. Create the Conda environment

Run the following command from the project directory (where `environment.yml` is located):

```bash
conda env create -f environment.yml
```

This command creates the `ngs` environment and installs all the packages listed in `environment.yml`.

### 3. Activate the environment

```bash
conda activate ngs
```

This activates the environment so that the installed bioinformatics tools are available.

### 4. Check the installation

```bash
fastqc --version
multiqc --version
trimmomatic -version
bwa
samtools --version
```


## Repository Structure

- `scripts/`: Analysis scripts
- `results/`: Selected analysis outputs and summary tables
- `logs/`: Log files
- `README.md`: Project documentation

## Reference Genome

*Synechocystis* sp. PCC 6803.

The reference genome and annotation files are used for read alignment and variant annotation. Their original sources should be acknowledged here.

## Notes

This repository contains the scripts and selected results required to document and reproduce the analysis. Large raw sequencing files and intermediate files are not included.
