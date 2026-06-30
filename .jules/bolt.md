## 2025-05-14 - Optimized JSON processing with jq
**Learning:** Python3 interpreter startup overhead is significant (~0.5s per call) compared to jq (~0.01s). In shell scripts or orchestration files performing simple JSON extraction, jq provides a ~50x speedup and better robustness than grep-based parsing.
**Action:** Prefer jq (v1.7+) over python3 for lightweight JSON manipulation in shell scripts and orchestration files.
