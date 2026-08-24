# Public Benchmark Corpus

`corpus.json` is the public, redistributable smoke corpus for r2inspect's
report-v1 benchmark. It contains benign cross-format executables, malformed
inputs, and a synthetic UPX-signature fixture. Labels and SHA-256 values are
maintained independently from analyzer output.

The corpus intentionally contains no downloaded malware. It is suitable for
pull-request and nightly reproducibility checks; private malware evaluation
must remain outside this repository.
