# Bolt's Journal - Critical Learnings

## 2026-06-20 - Initializing Bolt's Journal
**Learning:** Started performance optimization mission for academic-transformer.
**Action:** Identified Python 3 interpreter startup overhead as a bottleneck for small JSON tasks.

## 2026-06-20 - Replaced Python JSON parsing with jq
**Learning:** Python 3 interpreter startup is significantly slower (~260ms per call) than jq (~5ms per call) for simple JSON tasks in this environment. Benchmarks showed a >50x speedup for credential loading and error extraction.
**Action:** Use jq for all JSON parsing/manipulation in shell scripts and orchestration files where possible.
