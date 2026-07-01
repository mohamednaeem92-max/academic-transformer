## 2026-07-01 - Eliminate Interpreter Startup Overhead
**Learning:** In shell scripts and orchestration files, calling 'python3 -c' for lightweight JSON parsing introduces a significant (~300-800ms) delay due to interpreter startup. This adds up quickly in interactive pipelines.
**Action:** Use 'jq' for JSON manipulation in shell contexts. It is ~50-100x faster for these tasks and provides more robust parsing with better error handling (e.g., '.ok' check vs grep).
