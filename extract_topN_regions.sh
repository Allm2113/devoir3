#!/bin/bash
# Description: This script processes a BED file by extracting the top N regions 
# with the highest scores (column 5), and then generates a list of unique 
# chromosomes (column 1) where these regions are located.
#
# Usage: ./extract_best_regions.sh <file.bed> <N>
#
# Step 1: Read the input BED file and select the top N regions based on the score (5th column).
# Step 2: Write these N regions into a new output file.
# Step 3: From the new output file, extract the chromosome names (1st column).
# Step 4: Keep only unique chromosome names.
# Step 5: Write this list of unique chromosomes into a second output file.

input_file="$1"
N="$2"
base_name=$(basename "$input_file" .bed)

# Step 1 & 2
sort -k5,5nr "$input_file" | head -n "$N" > topN_"$N"_"$base_name".bed

# Step 3 to 5
cut -f1 topN_"$N"_"$base_name".bed | sort -u > chromosomes_topN_"$N"_"$base_name".txt

echo "Created: topN_${N}_${base_name}.bed and chromosomes_topN_${N}_${base_name}.txt"
