# Step 4. Merging all POD5 files into a single file

echo "=== Merging all POD5 files into a single file ===" && \
pod5 merge ./ --output data/combined_output.pod5 --recursive && \
echo -e "Step 4. Compleated: all files combined into combined_output.pod5 file. "