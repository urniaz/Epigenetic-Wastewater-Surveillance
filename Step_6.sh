# Step 6. Select reference genome, mapping, sorting and indexing   

# A) Select reference genome 
echo "=== Downloading and preparing reference genome (GRCh38.p14) ===" && \
mkdir -p genome && \
wget -q --show-progress -O GRCh38_latest_genomic.fna.gz "https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/001/405/GCF_000001405.40_GRCh38.p14/GCF_000001405.40_GRCh38.p14_genomic.fna.gz" && \
echo "Downloaded reference genome archive" && \
gunzip GRCh38_latest_genomic.fna.gz && \
mv GRCh38_latest_genomic.fna genome/
echo -e "Compleated: reference genome downloaded and unpacked to genome/GCF_000001405.40_GRCh38.p14_genomic.fna"

# B) Mapping reads with minimap2
echo "=== Mapping reads with minimap2 and preserving modification tags ===" && \
samtools fastq -T MM,ML processing/unmapped_calls_with_mods_5mCG_5hmCG.bam | \
minimap2 -ax map-ont -y -t 8 genome/GRCh38_latest_genomic.fna - | \
samtools view -Sb -q 45 -@ 8 - > processing/mapped_calls_with_mods_5mCG_5hmCG.bam && \
echo -e "Compleated: mapping completed. Output saved to mapped_calls_with_mods.bam"

# C) Sorting and indexing the BAM file
echo "=== Sorting the BAM file ===" && \
samtools sort -@ 8 processing/mapped_calls_with_mods_5mCG_5hmCG.bam -o processing/sorted_mapped_calls_with_mods_5mCG_5hmCG.bam && \
echo "BAM file sorted successfully" && \
echo "=== Indexing the sorted BAM file ===" && \
samtools index -@ 8 processing/sorted_mapped_calls_with_mods_5mCG_5hmCG.bam && \
echo -e "Compleated: BAM file sorted and indexed."