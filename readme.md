This was a small project meant to help me practice making variant calling pipelines. The sequencing data used here comes from HG001, from the Genome in a Bottle project.
The FASTQ data was obtained from https://downloads.pacbcloud.com/public/dataset/HiFiTE_Revio/Nov_2022/TwistAllianceDarkGene/ and it is PacBio HiFI data.


Steps completed:
* QC using fastqc
* Trimming using Trimmomatic
* Post-trimming QC
* Aligning of reads to HG38 using pbmm2
* Sorting BAM file with Samtools

To do:
* Variant calling
