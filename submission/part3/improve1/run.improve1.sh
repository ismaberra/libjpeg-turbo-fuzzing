#!/bin/bash

# Clone our fork of OSS Fuzz
git clone https://github.com/no-tech-no/oss-fuzz.git oss-fuzz

cd oss-fuzz || (echo "failed to clone oss-fuzz repo" && exit)

# TODO: Run fuzzer and generate coverage report
