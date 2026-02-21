<p align="center">
  <img src="https://img.shields.io/badge/r2inspect-Test%20Binaries-blue?style=for-the-badge" alt="r2inspect test binaries">
</p>

<h1 align="center">r2inspect-test-binaries</h1>

<p align="center">
  <strong>Centralized binary fixtures for r2inspect test and performance pipelines</strong>
</p>

<p align="center">
  <a href="https://github.com/seifreed/r2inspect-test-binaries"><img src="https://img.shields.io/badge/repo-GitHub-black?style=flat-square&logo=github" alt="Repository"></a>
  <a href="https://github.com/seifreed/r2inspect"><img src="https://img.shields.io/badge/consumer-r2inspect-blue?style=flat-square" alt="Consumer"></a>
</p>

---

## Overview

**r2inspect-test-binaries** stores the real executable fixtures used by `r2inspect` tests and performance checks.

This repository exists to:

- Keep binary assets separated from the main source repository
- Provide a single source of truth for test/perf fixtures
- Let CI/CD fetch fixture binaries on demand
- Simplify fixture maintenance and versioning

---

## Repository Layout

```text
fixtures/
  hello_pe.exe
  hello_elf
  hello_macho
  hello_macho_stripped
  edge_bad_pe.bin
  edge_high_entropy.bin
  edge_packed.bin
  edge_tiny.bin
```

All test and performance binaries are kept in **one folder**: `fixtures/`.

---

## How It Is Used

In `r2inspect` CI/CD, workflows clone this repository and copy `fixtures/*` into `samples/fixtures` before running tests.

Example:

```bash
git clone --depth 1 https://github.com/seifreed/r2inspect-test-binaries.git test-binaries
cp test-binaries/fixtures/* samples/fixtures/
```

---

## Scope

This repository should contain:

- Real binary fixtures required by tests/performance checks

This repository should not contain:

- Source code for `r2inspect`
- Generated reports, coverage files, or logs
- Large unrelated datasets

---

## Related Projects

- Main project: [seifreed/r2inspect](https://github.com/seifreed/r2inspect)

---

## License

Fixtures are provided for testing and research workflows in `r2inspect`.

For project licensing details, see the main repository:
[seifreed/r2inspect](https://github.com/seifreed/r2inspect)
