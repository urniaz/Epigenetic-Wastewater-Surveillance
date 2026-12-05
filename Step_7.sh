# Step 7 Generating methylation pileup with modkit

# A Confidence Summary
echo "=== Starting modkit summary ===" && \
# loop from 75 to 95 by 5
for p in $(seq 75 5 95); do
  # 75 -> 0.75
  threshold="0.${p}"
  
  echo "=== Starting modkit for threshold ${threshold} ==="
  
  modkit summary processing/sorted_mapped_calls_with_mods_5mCG_5hmCG.bam \
    --mod-threshold m:${threshold} \
    --mod-threshold h:${threshold} \
    --mod-threshold C:${threshold} \
    --threads 8 > results/confidence_summary/confidence_summary_${threshold}_step7.txt
done

echo "Compleated: modkit completed. Output saved to results/confidence_summary"

# B Methylation with Filtering
echo "===  Generating methylation pileup with modkit ===" && \
modkit pileup \
  --ref genome/GRCh38_latest_genomic.fna \
  --cpg \
  --combine-strands \
  --mod-threshold m:0.95 \
  --mod-threshold h:0.95 \
  --mod-threshold C:0.95 \
  --modified-bases 5mC 5hmC \
  --threads 8 \
  --log results/log.txt \
  processing/sorted_mapped_calls_with_mods_5mCG_5hmCG.bam results/methylation_summary.bed && \
echo -e "Compleated: methylation pileup completed. Results saved to results/methylation_summary.bed"

# C Export
echo "=== Extracting head lines ===" && \
cat results/methylation_summary.bed > results/methylation_summary.txt && \
echo "Extracted to results/methylation_summary.txt" && \

# D Annotations
echo "=== Downloading and preparing annotations (GRCh38.p14) ===" && \
if [ ! -f "genome/GCF_000001405.40_GRCh38.p14_genomic.gtf" ]; then
  wget -q --show-progress -O GCF_000001405.40_GRCh38.p14_genomic.gtf.gz  "https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/000/001/405/GCF_000001405.40_GRCh38.p14/GCF_000001405.40_GRCh38.p14_genomic.gtf.gz" && \
  gunzip GCF_000001405.40_GRCh38.p14_genomic.gtf.gz && \
  mv GCF_000001405.40_GRCh38.p14_genomic.gtf genome/ 
else
  echo ""
fi
bedtools intersect -a results/methylation_summary.txt -b genome/GCF_000001405.40_GRCh38.p14_genomic.gtf -wb > results/methylation_summary_annotated.txt && \
echo "Compleated: Annotations added."

echo -e "Protocol compleated."