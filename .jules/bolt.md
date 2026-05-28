# Bolt's Journal - Critical Learnings

## 2025-05-14 - Python vs jq for JSON parsing in Shell/Orchestration
**Learning:** Using `python3` for simple JSON parsing in shell scripts or orchestration files adds significant overhead (~340ms vs ~5ms for `jq` in this environment). In an interactive pipeline like `academic-transformer`, this latency is perceptible and adds up across multiple gates.
**Action:** Always prefer `jq` for JSON manipulation in shell environments when available.
