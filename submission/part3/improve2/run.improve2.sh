#!/bin/bash

# Clone our fork of OSS Fuzz
git clone https://github.com/jadtl/oss-fuzz.git oss-fuzz

cd oss-fuzz || (echo "failed to clone oss-fuzz repo" && exit)

# Define project and target fuzzer
PROJECT=libjpeg-turbo
TARGET=compress_fuzzer_nosimd
CORPUS_DIR=build/out/libjpeg-turbo/corpus

# Build project
python3 infra/helper.py build_image $PROJECT
python3 infra/helper.py build_fuzzers --sanitizer=coverage $PROJECT

# Prepare corpus
mkdir -p $CORPUS_DIR
unzip build/out/libjpeg-turbo/decompress_yuv_fuzzer_seed_corpus.zip -d $CORPUS_DIR

# Run fuzzer for enough time
python3 infra/helper.py run_fuzzer $PROJECT $TARGET /out/corpus -- -max_total_time=14400

# Generate coverage report
python3 infra/helper.py coverage $PROJECT --corpus-dir=$CORPUS_DIR --fuzz-target=$TARGET
