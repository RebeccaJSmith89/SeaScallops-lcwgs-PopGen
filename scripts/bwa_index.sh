#!/bin/bash
#SBATCH --job-name=bwa_index
#SBATCH --output=logs/bwa_index.log
#SBATCH --error=logs/bwa_index.err
#SBATCH --time=4:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=30G

date

BASEDIR=/nfs5/external/Gurr_Lab/smitr252/SeaScallops-lcwgs-PopGen
REF=$BASEDIR/data/reference.fasta

bwa-mem2 index $REF

date
