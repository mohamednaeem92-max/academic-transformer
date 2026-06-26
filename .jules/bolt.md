## 2026-06-26 - [JSON Processing Overhead]
**Learning:** Python3 interpreter startup overhead in this environment is approximately 300ms to 1s per call. For trivial JSON tasks (parsing/generation in shell scripts), this adds up significantly, especially in loops or orchestration steps. `jq` handles these same tasks in ~10-20ms.
**Action:** Use `jq` instead of `python3 -c` for JSON manipulation in shell scripts and orchestration files to minimize latency.
