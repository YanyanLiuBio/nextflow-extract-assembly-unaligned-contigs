#!/usr/bin/env bash
set -euo pipefail

MAP_FILE="map.txt"           # your map file
S3_BASE="s3://seqwell-ref"   # S3 bucket with references
OUT_DIR="ref"

mkdir -p "$OUT_DIR"

# Extract unique reference names from the 2nd column
refs=$(awk '{print $2}' "$MAP_FILE" | sort -u)

for ref in $refs; do
    s3_path="${S3_BASE}/${ref}.fa"
    out_file="${OUT_DIR}/${ref}.fa"

    if [[ -f "$out_file" ]]; then
        echo "Reference $ref already exists, skipping."
    else
        echo "Downloading $ref ..."
        aws s3 cp "$s3_path" "$out_file"
    fi
done
