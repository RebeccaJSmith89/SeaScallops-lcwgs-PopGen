#!/bin/bash
#SBATCH --job-name=multiqc
#SBATCH --output=logs/multiqc_%j.log
#SBATCH --error=logs/multiqc_%j.err
#SBATCH --time=00:30:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G

multiqc results/fastqc/ -o results/multiqc/
