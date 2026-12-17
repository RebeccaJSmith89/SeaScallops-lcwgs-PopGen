#!/bin/bash
#SBATCH --job-name=fastqc
#SBATCH --output=logs/fastqc_%j.log
#SBATCH --error=logs/fastqc_%j.err
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
basedir=/home/fw/smitr252/SeaScallops-lcwgs-PopGen
samplist=/home/fw/smitr252/SeaScallops-lcwgs-PopGen/sample_lists/fastq_list.txt 

for sample in $(cat $samplist); do
    fastqc $basedir/data/raw_fastq/${sample}_L001_R1_001.fastq.gz \
       $basedir/data/raw_fastq/${sample}_L001_R2_001.fastq.gz \
       -o $basedir/results/fastqc/
done
