# Step 3. Multi Fasta5 to pod5

# Parameters
FOLDERS="C8 C12 C13 C16 C21"

for id in $FOLDERS; do \
  echo "=== Converting ${id} from multi-FAST5 to POD5 ===" && \
  pod5 convert fast5 "data/multi_read_output_${id}" --output "data/raw_signals_${id}.pod5" && \
  #rm -rf "data/multi_read_output_${id}"
  echo "Created raw_signals_${id}.pod5" ; \
done && echo -e "Step 3. Compleated:  all files converted to pod5."