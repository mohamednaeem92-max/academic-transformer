## 2026-06-10 - Replace Python3 with jq for JSON overhead reduction
**Learning:** In this environment, `python3 -c` has a significant startup overhead (~1s) compared to `jq` (~10ms) when performing simple JSON parsing in shell scripts or orchestration files.
**Action:** Use `jq` for all lightweight JSON manipulation to avoid blocking the main execution flow and improve perceived performance of the transformation pipeline.
