#!/bin/bash
#SBATCH --job-name=trimm
#SBATCH --output=logs/trim_%A_%a.log
#SBATCH --error=logs/trim_%A_%a.err
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --array=1-120%20

date

BASEDIR=/home/fw/smitr252/work/SeaScallops-lcwgs-PopGen
SAMPLELIST=/home/fw/smitr252/work/SeaScallops-lcwgs-PopGen/sample_lists/fastq_list.txt
ADAPTERS=/home/fw/smitr252/work/SeaScallops-lcwgs-PopGen/data/TruSeq3-PE.fa

RAWFASTQSUFFIX1=_L001_R1_001.fastq.gz
RAWFASTQSUFFIX2=_L001_R2_001.fastq.gz

SAMPLEFILE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" $SAMPLELIST)
RAWFASTQ_ID=$BASEDIR/data/raw_fastq/$SAMPLEFILE
SAMPLEADAPT=$BASEDIR/results/adapter_clipped/$SAMPLEFILE

# Check if output already exists and is valid (gzip -t catches truncated files)
F_PAIRED=${SAMPLEADAPT}_adapter_clipped_f_paired.fastq.gz
R_PAIRED=${SAMPLEADAPT}_adapter_clipped_r_paired.fastq.gz
F_UNPAIRED=${SAMPLEADAPT}_adapter_clipped_f_unpaired.fastq.gz
R_UNPAIRED=${SAMPLEADAPT}_adapter_clipped_r_unpaired.fastq.gz

if [[ -s "$F_PAIRED" && -s "$R_PAIRED" && -s "$F_UNPAIRED" && -s "$R_UNPAIRED" ]] && \
   gzip -t "$F_PAIRED" 2>/dev/null && gzip -t "$R_PAIRED" 2>/dev/null; then
    echo "Sample $SAMPLEFILE already complete and valid. Skipping."
    date
    exit 0
else
    echo "Sample $SAMPLEFILE needs trimming (missing or corrupt output). Running Trimmomatic."
fi

trimmomatic PE -threads 4 -phred33 \
    $RAWFASTQ_ID$RAWFASTQSUFFIX1 \
    $RAWFASTQ_ID$RAWFASTQSUFFIX2 \
    $F_PAIRED $F_UNPAIRED \
    $R_PAIRED $R_UNPAIRED \
    ILLUMINACLIP:$ADAPTERS:2:30:10:1:true MINLEN:40

date
