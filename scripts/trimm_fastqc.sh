#!/bin/bash
#SBATCH --job-name=trimmed_Fqc
#SBATCH --output=logs/fastqc_%A_%a.log
#SBATCH --error=logs/fastqc_%A_%a.err
#SBATCH --time=4:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --array=1-120%20

date

BASEDIR=/nfs5/external/Gurr_Lab/smitr252/SeaScallops-lcwgs-PopGen
SAMPLELIST=$BASEDIR/sample_lists/fastq_list.txt

SAMPLEFILE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" $SAMPLELIST)
SAMPLEADAPT=$BASEDIR/results/adapter_clipped/$SAMPLEFILE

mkdir -p $BASEDIR/results/fastqc_trimmed

fastqc -t 4 \
    ${SAMPLEADAPT}_adapter_clipped_f_paired.fastq.gz \
    ${SAMPLEADAPT}_adapter_clipped_r_paired.fastq.gz \
    -o $BASEDIR/results/fastqc_trimmed
date
