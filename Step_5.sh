# Step 5 Select Dorado model

# A Download Dorado  
if [ ! -d "dorado-0.9.6-osx-arm64" ]; then
    echo "Downloading dorado ..."
    wget --show-progress "https://cdn.oxfordnanoportal.com/software/analysis/dorado-0.9.6-osx-arm64.zip" -O "dorado.zip" && \
    unzip "dorado.zip" && \
    rm "dorado.zip" && \
    echo "Done! Dorado is ready in './dorado' folder."
else
    echo ""
fi

# B Download the model
echo "=== Downloading Dorado model ===" && \
./dorado-0.9.6-osx-arm64/bin/dorado download --model dna_r9.4.1_e8_sup@v3.3 && \
echo -e "Compleated: model downloaded."

    
# C Dorado basecalling
mkdir -p processing
mkdir -p results

echo "=== Starting Dorado basecalling for 5mCG_5hmCG ===" && \
./dorado-0.9.6-osx-arm64/bin/dorado basecaller dna_r9.4.1_e8_sup@v3.3 data/combined_output.pod5 --modified-bases 5mCG_5hmCG > processing/unmapped_calls_with_mods_5mCG_5hmCG.bam && \
./dorado-0.9.6-osx-arm64/bin/dorado summary processing/unmapped_calls_with_mods_5mCG_5hmCG.bam > results/sequencing_summary.txt && \
pycoQC --summary_file results/sequencing_summary.txt --html_outfile results/pycoqc_report.html 
echo -e "Compleated: basecalling completed. Output saved to results/unmapped_calls_with_mods_5mCG_5hmCG.bam"

# D Confidence Summary
mkdir -p results/confidence_summary

echo "=== Starting modkit summary ===" && \
# loop from 75 to 95 by 5
for p in $(seq 75 5 95); do
  # 75 -> 0.75
  threshold="0.${p}"
  
  echo "=== Starting modkit for threshold ${threshold} ==="
  
  modkit summary processing/unmapped_calls_with_mods_5mCG_5hmCG.bam \
    --mod-threshold m:${threshold} \
    --mod-threshold h:${threshold} \
    --mod-threshold C:${threshold} \
    --threads 8 > results/confidence_summary/confidence_summary_${threshold}_step5.txt
done

echo "Compleated: modkit completed. Output saved to results/confidence_summary"

echo "Step 5: Compleated."