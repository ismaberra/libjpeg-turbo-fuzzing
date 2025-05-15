#!/bin/bash

# Clone our fork of OSS Fuzz
git clone https://github.com/ismaberra/oss-fuzz.git oss-fuzz

cd oss-fuzz || (echo "failed to clone oss-fuzz repo" && exit)

set -e

# Define project and target fuzzer
PROJECT=libjpeg-turbo
TARGET=decompress_yuv_fuzzer
CORPUS_DIR=build/out/libjpeg-turbo/corpus

# Step 1: Build Docker image and instrumented fuzzers for coverage
python3 infra/helper.py build_image $PROJECT
python3 infra/helper.py build_fuzzers --sanitizer=coverage $PROJECT

# Step 2: Prepare the corpus directory and unzip the seed corpus
mkdir -p $CORPUS_DIR
unzip build/out/libjpeg-turbo/decompress_yuv_fuzzer_seed_corpus.zip -d $CORPUS_DIR

# Step 3: Run the fuzzer with the seed corpus for 60 seconds
python3 infra/helper.py run_fuzzer $PROJECT $TARGET /out/corpus -- -max_total_time=14400

# Step 4: Generate the coverage report
python3 infra/helper.py coverage $PROJECT --corpus-dir=$CORPUS_DIR --fuzz-target=$TARGET
