#!/bin/bash
set -e

# Move to repository root
cd "$(dirname "$0")/.."

echo "--- Generating err_data.cc ---"
go run ./util/pregenerate err_data.cc
cp -f gen/crypto/err_data.cc ./err_data.cc
echo "SUCCESS: err_data.cc generated and copied to root folder."