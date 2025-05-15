#!/bin/bash

# Clone the branch from our fork that contains the PoC
git clone -b 1.5.x https://github.com/no-tech-no/libjpeg-turbo-fuzzing-part4/tree/1.5.x libjpeg-turbo
cd libjpeg-turbo || (echo "failed to clone repo" && exit)

# Build the project with autoconf
autoreconf -fi
./configure
make

# Run the Proof-of-Concept
./poc test_jpeg.jpg
