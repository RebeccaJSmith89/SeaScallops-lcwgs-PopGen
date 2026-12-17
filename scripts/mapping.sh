#!/bin/bash
#SBATCH --job-name=map2bam
#SBATCH --output=logs/Map2sam/_%A_%a.log
#SBATCH --error=logs/Map2sam/_%A_%a.err
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=24G
#SBATCH --array=1-120%20

date

BASEDIR=/nfs5/external/Gurr_Lab/smitr252/SeaScallops-lcwgs-PopGen
SAMPLELIST=$BASEDIR/sample_lists/fastq_list.txt
REF=$BASEDIR/data/reference.fasta

SAMPLEFILE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" $SAMPLELIST)
R1=$BASEDIR/results/adapter_clipped/${SAMPLEFILE}_adapter_clipped_f_paired.fastq.gz
R2=$BASEDIR/results/adapter_clipped/${SAMPLEFILE}_adapter_clipped_r_paired.fastq.gz
OUTBAM=$BASEDIR/results/bam/${SAMPLEFILE}_filtered.bam

mkdir -p $BASEDIR/results/bam

# Align to reference, convert SAM to BAM, filter q<20, coordinate sort
bwa-mem2 mem -t 8 $REF $R1 $R2 \
    | samtools view -bSh -q 20 \
    -o $OUTBAM

date
