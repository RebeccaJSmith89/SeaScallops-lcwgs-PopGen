#!/bin/bash
#SBATCH --job-name=trimm
#SBATCH --output=logs/trim_%A_%a.log
#SBATCH --error=logs/trim_%A_%a.err
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --array=1-120%20

date

BASEDIR=/home/fw/smitr252/SeaScallops-lcwgs-PopGen
SAMPLELIST=/home/fw/smitr252/SeaScallops-lcwgs-PopGen/sample_lists/fastq_list.txt 
SAMPLETABLE=/home/fw/smitr252/SeaScallops-lcwgs-PopGen/sample_lists/fastq_table.tsv
ADAPTERS=/home/fw/smitr252/SeaScallops-lcwgs-PopGen/data/TruSeq3-PE.fa

RAWFASTQSUFFIX1=_L001_R1_001.fastq.gz # Suffix to raw fastq files. Use forward reads with paired-end data.
RAWFASTQSUFFIX2=_L001_R2_001.fastq.gz # Suffix to raw fastq files. Use reverse reads with paired-end data. 


SAMPLEFILE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" $SAMPLELIST)
#input and ouput paths
    RAWFASTQ_ID=$BASEDIR/data/raw_fastq/$SAMPLEFILE
    SAMPLEADAPT=$BASEDIR/results/adapter_clipped/$SAMPLEFILE

 trimmomatic PE -threads 4 -phred33 \
    $RAWFASTQ_ID$RAWFASTQSUFFIX1 \
    $RAWFASTQ_ID$RAWFASTQSUFFIX2 \
    ${SAMPLEADAPT}_adapter_clipped_f_paired.fastq.gz \
    ${SAMPLEADAPT}_adapter_clipped_f_unpaired.fastq.gz \
    ${SAMPLEADAPT}_adapter_clipped_r_paired.fastq.gz \
    ${SAMPLEADAPT}_adapter_clipped_r_unpaired.fastq.gz \
    ILLUMINACLIP:$ADAPTERS:2:30:10:1:true MINLEN:40


date
