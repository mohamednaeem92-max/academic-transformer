## 2025-05-14 - Python vs jq for JSON parsing in Shell
**Learning:** Python 3 interpreter startup overhead is significant (~1.1s) compared to `jq` (~0.01s) for simple JSON parsing tasks in shell scripts. In orchestration pipelines where these scripts or snippets are called frequently, this adds up to noticeable latency.
**Action:** Use `jq` for JSON parsing and generation in shell scripts and orchestration instructions when available.
