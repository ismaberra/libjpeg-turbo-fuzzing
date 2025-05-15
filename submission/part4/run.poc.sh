#!/bin/bash

# Clone the branch from our fork that contains the PoC
git clone -b 1.5.x https://github.com/jadtl/libjpeg-turbo.git libjpeg-turbo
cd libjpeg-turbo || (echo "failed to clone repo" && exit)

# Build the project with autoconf
autoreconf -fi
./configure
make

# Run the Proof-of-Concept
./poc
