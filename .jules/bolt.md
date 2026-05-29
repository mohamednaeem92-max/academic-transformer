## 2025-05-24 - [Python vs jq Startup Overhead]
**Learning:** In this environment, `python3` has a significant interpreter startup overhead (~300ms), whereas `jq` is near-instant (~6ms). For orchestration scripts and shell utilities that perform simple JSON parsing or generation, `jq` provides a massive (50x+) performance gain.
**Action:** Prefer `jq` (v1.7+) over `python3` for lightweight JSON manipulation in shell scripts and orchestration files.
