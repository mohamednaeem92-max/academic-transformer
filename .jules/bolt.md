## 2026-06-23 - Python vs jq Overhead
**Learning:** For small JSON tasks in shell scripts, `python3 -c` introduces significant interpreter startup overhead (~300ms per call), while `jq` is near-instant (~5ms).
**Action:** Prefer `jq` for lightweight JSON parsing and manipulation in shell scripts and orchestration files.
