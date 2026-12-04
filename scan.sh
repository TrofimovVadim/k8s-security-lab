#!/bin/bash

if [ -z "$1" ]; then
  echo "Error: specify file name!"
  exit 1
fi

DIR=$1
FAILED=0

for FILE in "$DIR"/*.yaml; do
  [ -e "$FILE" ] || continue

echo "Check file: $FILE"

docker run --rm -v "$HOME/.cache:/root/.cache/" -v "$PWD:/work" aquasec/trivy config --exit-code 1 "/work/$FILE"

if [ $? -ne 0 ]; then
  echo "FAIL: Errors found in $FILE"
  FAILED=$((FAILED + 1))
else 
  echo "OK: file $FILE is clear"
  fi
done

if [ "$FAILED" -gt 0 ]; then
  echo "Total failed files: $FAILED"
  exit 1
else
  echo "All files are clear"
  exit 0
fi

