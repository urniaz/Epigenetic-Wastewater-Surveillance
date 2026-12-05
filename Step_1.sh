# Step 1. Download the data

mkdir -p data

# === C21 ===
echo "=== Processing file: C21 ==="
wget --show-progress "https://sra-pub-src-1.s3.amazonaws.com/ERR2640735/C21.fast5.tar.gz.1" -O "C21.fast5.tar.gz"
tar -xvzf "C21.fast5.tar.gz" -C data
rm "C21.fast5.tar.gz"
echo "Done C21"

# === C08 ===
echo "=== Processing file: C08 ==="
wget --show-progress "https://sra-pub-src-1.s3.amazonaws.com/ERR2640731/C08.fast5.tar.gz.1" -O "C08.fast5.tar.gz"
tar -xvzf "C08.fast5.tar.gz" -C data
rm "C08.fast5.tar.gz"
echo "Done C08"

# === C12 ===
echo "=== Processing file: C12 ==="
wget --show-progress "https://sra-pub-src-1.s3.amazonaws.com/ERR2640732/C12.fast5.tar.gz.1" -O "C12.fast5.tar.gz"
tar -xvzf "C12.fast5.tar.gz" -C data
rm "C12.fast5.tar.gz"
echo "Done C12"

# === C16 ===
echo "=== Processing file: C16 ==="
wget --show-progress "https://sra-pub-src-1.s3.amazonaws.com/ERR2640733/C16.fast5.tar.gz.1" -O "C16.fast5.tar.gz"
tar -xvzf "C16.fast5.tar.gz" -C data
rm "C16.fast5.tar.gz"
echo "Done C16"

# === C13 ===
echo "=== Processing file: C13 ==="
wget --show-progress "https://sra-pub-src-1.s3.amazonaws.com/ERR2640734/C13.fast5.tar.gz.1" -O "C13.fast5.tar.gz"
tar -xvzf "C13.fast5.tar.gz" -C data
rm "C13.fast5.tar.gz"
echo "Done C13"

echo -e "Step 1. Completed: files downloaded and extracted."