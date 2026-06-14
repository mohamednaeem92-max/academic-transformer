## 2024-05-24 - Python vs jq Startup Overhead for JSON Tasks
**Learning:** In this environment, `python3 -c` for simple JSON parsing adds significant latency (approx. 900ms to 1.4s) due to interpreter startup. `jq` performs the same task in approximately 8ms to 45ms, offering a ~60x-100x speedup for shell-based JSON tasks.
**Action:** Always prefer `jq` over `python3` for lightweight JSON manipulation in shell scripts and orchestration files to minimize execution overhead.
