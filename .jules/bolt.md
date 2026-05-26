# Bolt's Journal - Academic Transformer

## 2025-05-14 - Initializing Performance Hunt
**Learning:** Found that `python3` is being used for lightweight JSON parsing in shell scripts and orchestrator files, which introduces significant overhead (~900ms per call) compared to `jq` (~10ms).
**Action:** Replace `python3` with `jq` for JSON parsing tasks to improve responsiveness.
