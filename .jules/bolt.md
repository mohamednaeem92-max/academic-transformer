## 2025-05-14 - Python vs jq for JSON parsing
**Learning:** In this environment, `python3 -c` interpreter startup overhead for simple JSON tasks is approximately 1s, while `jq` takes approximately 8ms.
**Action:** Use `jq` for lightweight JSON parsing in shell scripts and orchestration files to eliminate significant latency.
