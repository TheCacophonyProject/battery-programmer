#!/bin/bash

# Exit on errors
set -e

# Move to the directory of this script
cd "$(dirname "$0")"

# Build the package
nfpm package -p deb
