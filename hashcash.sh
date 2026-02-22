#!/bin/bash

RESOURCE="kasaksimmi@gmail.com"

echo "Running Hashcash CLI for bits 0 → 50"
echo "-------------------------------------"

for BITS in $(seq 0 40)
do
  echo ""
  echo "===== Difficulty: $BITS bits ====="

  START=$(date +%s)

  # Generate stamp using official hashcash
  STAMP=$(hashcash -b $BITS -m $RESOURCE)

  END=$(date +%s)

  echo "Stamp:"
  echo "$STAMP"

  echo ""
  echo "Verification:"
  hashcash -b $BITS -r $RESOURCE -c "$STAMP" -d

  echo ""
  echo "Time taken: $((END - START)) seconds"
  echo "-------------------------------------"
done

