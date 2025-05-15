#!/bin/bash

# Clone our fork of OSS Fuzz
git clone https://github.com/ismaberra/oss-fuzz.git oss-fuzz

cd oss-fuzz || (echo "failed to clone oss-fuzz repo" && exit)

set -e

PROJECT=libjpeg-turbo
TARGET=tj3SaveImage16_fuzzer
CORPUS_DIR=build/out/libjpeg-turbo/tj3save_corpus

# Build with coverage instrumentation
python3 infra/helper.py build_image $PROJECT
python3 infra/helper.py build_fuzzers --sanitizer=coverage $PROJECT

# Prepare corpus
mkdir -p $CORPUS_DIR
unzip build/out/libjpeg-turbo/tj3SaveImage16_fuzzer_seed_corpus.zip -d $CORPUS_DIR

# Fuzzing
python3 infra/helper.py run_fuzzer $PROJECT $TARGET /out/tj3save_corpus -- -max_total_time=14400

# Coverage report
python3 infra/helper.py coverage $PROJECT \
  --corpus-dir=$CORPUS_DIR \
  --fuzz-target=$TARGET
