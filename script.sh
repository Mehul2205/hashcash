#!/bin/bash

RESOURCE="mehul@assignment"
BITS=4
VERSION="1"
DATE=$(date +%y%m%d)
RAND=$RANDOM
COUNTER=0

echo "Starting Hashcash generation..."
echo "Resource: $RESOURCE"
echo "Difficulty: $BITS bits"

start_time=$(date +%s)

while true
do
  STAMP="$VERSION:$BITS:$DATE:$RESOURCE::$RAND:$COUNTER"
  HASH=$(echo -n "$STAMP" | sha1sum | awk '{print $1}')

  # Check if hash starts with required zero hex chars (approx bits/4)
  REQUIRED_ZEROS=$(printf '%0.s0' $(seq 1 $((BITS/4))))

  if [[ $HASH == $REQUIRED_ZEROS* ]]; then
    end_time=$(date +%s)
    echo ""
    echo "✔ VALID HASHCASH STAMP FOUND"
    echo "---------------------------------"
    echo "Stamp:"
    echo "$STAMP"
    echo ""
    echo "SHA1 Hash:"
    echo "$HASH"
    echo ""
    echo "Time taken: $((end_time - start_time)) seconds"
    echo "Counter value: $COUNTER"
    break
  fi

  ((COUNTER++))
done

