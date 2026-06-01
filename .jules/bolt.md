## 2024-11-12 - Python vs jq for JSON in Shell Scripts
**Learning:** In this environment, `python3` has a substantial interpreter startup overhead (~900ms) compared to `jq` (~10ms). Using `python3 -c` for simple JSON parsing or generation in shell scripts and orchestration files adds significant latency to each call.
**Action:** Use `jq` (v1.7+) for lightweight JSON operations in shell scripts. Ensure variables are passed using `--arg` for safety and correctness. Use the `//` operator to handle missing keys gracefully.
