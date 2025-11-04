#!/usr/bin/env bash
set -euo pipefail

S3_BASE="s3://seqwell-analysis/20250516_Admera_Health/spades_busco/SPADES"
OUT_DIR="spades_contigs"

mkdir -p "$OUT_DIR"

# List objects and keep only exact contigs.fasta matches
aws s3 ls --recursive "$S3_BASE/" \
  | awk '$4 ~ /SPADES\/[^/]+_spades_out\/contigs\.fasta$/ {print $4}' \
  | while read -r path; do
      # Double-check file name to ensure it's exactly "contigs.fasta"
      filename=$(basename "$path")
      if [[ "$filename" == "contigs.fasta" ]]; then
          sample_id=$(basename "$(dirname "$path")" _spades_out)
          echo "Downloading contigs.fasta for $sample_id ..."
          aws s3 cp "s3://seqwell-analysis/$path" "${OUT_DIR}/${sample_id}.contigs.fasta"
      fi
    done
