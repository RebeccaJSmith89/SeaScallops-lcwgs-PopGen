#!/bin/bash
#SBATCH --job-name=bam_process
#SBATCH --output=logs/bamprocess/_%A_%a.log
#SBATCH --error=logs/bamprocess/_%A_%a.err
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=24G
#SBATCH --array=1-120%20

date

BASEDIR=/nfs5/external/Gurr_Lab/smitr252/SeaScallops-lcwgs-PopGen
SAMPLELIST=$BASEDIR/sample_lists/fastq_list.txt

SAMPLEFILE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" $SAMPLELIST)
INBAM=$BASEDIR/results/bam/${SAMPLEFILE}_filtered.bam
OUTBAM=$BASEDIR/results/bam/${SAMPLEFILE}_dedup.bam

## BAM processing pipeline:
# 1. Fill in missing mate pair data and add mate score tags (input already name-ordered from BWA-MEM2)
# 2. Coordinate sort
# 3. Remove PCR duplicates and clip overlapping read pairs
samtools fixmate -m -@ 8 $INBAM - \
    | samtools sort -@ 8 - \
    | samtools markdup -c -@ 8 - $OUTBAM

# Index and get mapping stats
samtools index $OUTBAM
samtools flagstat $OUTBAM > $BASEDIR/results/bam/${SAMPLEFILE}_flagstat.txt
samtools coverage $OUTBAM > $BASEDIR/results/bam/${SAMPLEFILE}_coverage.txt

date
