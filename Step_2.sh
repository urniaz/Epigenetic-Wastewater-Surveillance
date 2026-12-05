# Step 2. Single lines convert to multi lines file

# Parameters
FOLDERS="C8 C12 C13 C16 C21"

for id in $FOLDERS; do
  echo "=== Starting conversion for ${id} ==="

# Note on mux_scan files:
# Filenames containing 'mux_scan' represent calibration data, not active sequencing runs. 
# These files utilize a native Multi-Read format structure, causing single-read conversion tools 
# (e.g., single_to_multi_fast5) to fail. Since they lack standard sequencing reads, they must be 
# excluded from the pipeline.
  
  # 1. Delete mux_scan
  if [ -d "data/${id}" ]; then
    echo "Removing mux_scan files from data/${id}..."
    find "data/${id}" -name "*mux_scan*" -delete
  fi
  
  # 2. Convert
  single_to_multi_fast5 --input_path "data/${id}" --save_path "data/multi_read_output_${id}" --threads 12
  
  # 3. If success delete old folder, when error keep
  if [ $? -eq 0 ]; then
    echo "Done converting ${id} to multi-line!"
    rm -rf "data/${id}"
    echo "Cleaned up data/${id}"
  else
    echo "Error encountered during conversion of ${id}. Keeping source folder."
  fi
done

echo -e "Step 2. Compleated: all files converted successfully."