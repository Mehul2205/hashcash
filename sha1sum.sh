#!/bin/bash

RESOURCE="kasaksimmi@gmail.com"

echo "Manual Hashcash using sha1sum"
echo "----------------------------------------------"

for BITS in $(seq 0 50)
do
	echo ""
	echo "===== Difficulty: $BITS bits ====="

	MINT_START=$(date +%s.%N)
	STAMP=$(hashcash -b $BITS -m $RESOURCE)
	MINT_END=$(date +%s.%N)
	MINT_TIME=$(echo "$MINT_END - $MINT_START" | bc)

	echo "Stamp:"
	echo "$STAMP"

	VAL_START=$(date +%s.%N)

	HASH=$(echo -n "$STAMP" | sha1sum | awk '{print $1}')

	BIN_STR=""
	for (( i=0; i<${#HASH}; i++ )); do
		case "${HASH:$i:1}" in
			0) BIN_STR+="0000" ;;  1) BIN_STR+="0001" ;;
			2) BIN_STR+="0010" ;;  3) BIN_STR+="0011" ;;
			4) BIN_STR+="0100" ;;  5) BIN_STR+="0101" ;;
			6) BIN_STR+="0110" ;;  7) BIN_STR+="0111" ;;
			8) BIN_STR+="1000" ;;  9) BIN_STR+="1001" ;;
			a|A) BIN_STR+="1010" ;;  b|B) BIN_STR+="1011" ;;
			c|C) BIN_STR+="1100" ;;  d|D) BIN_STR+="1101" ;;
			e|E) BIN_STR+="1110" ;;  f|F) BIN_STR+="1111" ;;
		esac
	done

	LEADING_ZEROS=0
	for (( i=0; i<${#BIN_STR}; i++ )); do
		if [ "${BIN_STR:$i:1}" == "0" ]; then
			LEADING_ZEROS=$((LEADING_ZEROS + 1))
		else
			break
		fi
	done

	VAL_END=$(date +%s.%N)
	VAL_TIME=$(echo "$VAL_END - $VAL_START" | bc)
	
	echo ""
	echo "SHA1 Hash  : $HASH"
	echo "Binary (first 32 bits): ${BIN_STR:0:32}"
	echo "Leading zero bits: $LEADING_ZEROS (required: $BITS)"

	if [ "$LEADING_ZEROS" -ge "$BITS" ]; then
		echo "VALID"
	else
		echo "INVALID"
	fi

	echo ""
	echo "Mint time      : ${MINT_TIME}s"
	echo "Validation time: ${VAL_TIME}s"	
	echo "-------------------------------------"

done