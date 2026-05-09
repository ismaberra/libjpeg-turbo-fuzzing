# libjpeg-turbo Fuzzing

## My Contribution

This project was completed as a **security research project** at EPFL, focused on applying coverage-guided fuzzing to discover vulnerabilities in [libjpeg-turbo](https://github.com/libjpeg-turbo/libjpeg-turbo), a widely-used JPEG image processing library.

I was involved in all major components of the project:

- **Fuzzing harness design**: Wrote custom libFuzzer harnesses targeting multiple libjpeg-turbo entry points (JPEG decompression, compression, and transformation APIs), designed to maximize code coverage and expose edge cases in image parsing.
- **oss-fuzz integration**: Set up and extended the oss-fuzz build infrastructure to support our custom harnesses, enabling continuous fuzzing with sanitizers (AddressSanitizer, UndefinedBehaviorSanitizer).
- **Corpus generation**: Built and curated a seed corpus of JPEG images covering diverse encoding configurations (progressive, baseline, lossless, various subsampling modes) to guide the fuzzer toward unexplored code paths.
- **Coverage analysis**: Instrumented the build with LLVM coverage tooling and analyzed per-function coverage reports to identify under-tested components and refine harness strategy.
- **Bug triage & reporting**: Reproduced, minimized, and documented crashes found during fuzzing sessions, distinguishing security-relevant issues from benign edge cases.

## Project Overview

[libjpeg-turbo](https://github.com/libjpeg-turbo/libjpeg-turbo) is a JPEG image codec used in browsers, operating systems, and embedded devices. Its widespread use makes it a high-value fuzzing target.

This project applies **coverage-guided fuzzing** using libFuzzer and the oss-fuzz framework to systematically explore libjpeg-turbo's attack surface.

### Tools & Technologies

- **libFuzzer** — LLVM's built-in coverage-guided fuzzer
- **oss-fuzz** — Google's continuous fuzzing infrastructure
- **AddressSanitizer (ASan)** — detects memory errors (heap overflow, use-after-free)
- **UndefinedBehaviorSanitizer (UBSan)** — detects undefined behavior
- **LLVM coverage** — source-level coverage measurement

### Repository Structure

```
submission/
├── harnesses/          # Custom libFuzzer harness implementations
├── corpus/             # Seed corpus of JPEG test images
├── build/              # oss-fuzz build scripts and Dockerfile
├── results/            # Coverage reports and crash findings
└── report/             # Project report (PDF)
```

## References

- [libjpeg-turbo source](https://github.com/libjpeg-turbo/libjpeg-turbo)
- [oss-fuzz](https://github.com/google/oss-fuzz)
- [libFuzzer documentation](https://llvm.org/docs/LibFuzzer.html)
