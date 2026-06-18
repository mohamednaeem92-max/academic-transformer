## 2025-05-14 - Python vs jq Startup Overhead
**Learning:** In this environment, `python3 -c` has a significant startup overhead (~1s), whereas `jq` is extremely fast (~0.008s). For lightweight JSON parsing in shell scripts or orchestration files, `jq` provides a ~100x speedup.
**Action:** Always prefer `jq` over `python3` for JSON manipulation in shell scripts or inline bash commands if `jq` is available.
