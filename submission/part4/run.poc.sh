#!/bin/bash
cd libjpeg-turbo-fuzzing-part4-1.5.x

# Build the project with autoconf
./build.sh

# Run the Proof-of-Concept
echo "Running the Proof-of-Concept..."
./poc test_jpeg.jpg

