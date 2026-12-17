# SeaScallops-lcWGS-PopGen

## Overview
Low-coverage whole genome sequencing (lcWGS) population genomics pipeline for Atlantic sea scallop (*Placopecten magellanicus*) samples spanning the Mid-Atlantic Bight (MAB) and Gulf of Maine (GOM). Part of the Scallopomics project at GurrLab, Oregon State University.

The primary goals are to elucidate molecular mechanisms and gene candidates underpinning warming and ocean acidification (OA) tolerance across MAB and GOM sea scallop populations using genotype likelihood-based population genomic approaches.

## Populations
| Population | Location | Region | n |
|---|---|---|---|
| COB | Cobscook Bay, ME | Northern Gulf of Maine | ~40 |
| HI | Hurricane Island, ME | Southern Gulf of Maine | ~40 |
| MAB | South of Long Island, NY | Mid-Atlantic Bight | ~40 |

## Reference Genome
PGA chromosome-level assembly (*P. magellanicus*; Wiborg 2023), 19 primary chromosomal scaffolds. Reference individual collected from Hurricane Island, ME (Hurricane Island Center for Science and Leadership aquaculture lease).

## Software
| Tool | Version | Use |
|---|---|---|
| FastQC | v0.12.1 | Raw and trimmed read QC |
| Trimmomatic | v0.39 | Adapter trimming |
| BWA-MEM2 | v2.2.1 | Reference indexing and read alignment |
| SAMtools | v1.25 | BAM conversion, processing, QC |
| ANGSD | TBD | Genotype likelihood estimation |
| PCAngsd | TBD | PCA from genotype likelihoods |

## Pipeline Overview
1. **FastQC** — quality assessment of raw reads
2. **Trimmomatic** — adapter clipping (TruSeq3-PE), minimum length 40 bp
3. **BWA-MEM2** — alignment of trimmed reads to reference genome; reads with mapping quality < 20 excluded
4. **SAMtools** — SAM to BAM conversion; fixmate; coordinate sort; PCR duplicate removal and overlapping read pair clipping (markdup); indexing
5. **ANGSD** — genotype likelihood estimation and site filtering *(in progress)*
6. **PCAngsd** — PCA and population structure *(in progress)*

## Directory Structure
```
SeaScallops-lcwgs-PopGen/
├── data/                        # Reference genome and raw fastq symlinks (not tracked)
├── logs/                        # SLURM job logs (not tracked)
├── results/
│   ├── bam/                     # Processed BAM files (not tracked)
│   └── bam_qc_summary.tsv       # Per-sample mapping and coverage statistics
├── sample_lists/
│   └── fastq_list.txt           # 120 sample names
└── scripts/
    ├── trimmomatic.sh           # Adapter trimming array job
    ├── bwa_index.sh             # Reference genome indexing
    ├── fastqc.sh                # FastQC on trimmed reads
    ├── multiqc.sh               # MultiQC aggregation
    ├── mapping.sh               # BWA-MEM2 alignment + SAMtools view
    └── bam_process.sh           # fixmate, sort, markdup, index, flagstat, coverage
```

## QC Summary
After quality filtering and duplicate removal across 120 individuals:
- Mean reads per sample: 39.6M (range: 26.6–57.3M)
- Mapping rate: 100% across all samples
- Mean properly paired: 96.3% (range: 94.4–97.0%)
- Mean depth on primary scaffolds: 2.55x (range: 1.67–3.57x)
- Mean scaffold bases covered at ≥1x: 65.5% (range: 56.0–70.4%)

## HPC
Oregon State University CQLS HPC (hpc.cqls.oregonstate.edu)
Working directory: `/nfs5/external/Gurr_Lab/smitr252/SeaScallops-lcwgs-PopGen/`

## Contact
Rebecca Smith — GurrLab, Oregon State University
