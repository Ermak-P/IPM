---
name: ipm-verification-before-completion
description: Verify IPM changes before completion using the actual build, NUnit tests, contract checks, and fresh evidence for the current revision.
---

# Verification before completion in IPM

Harness owns scheduling, retries and acceptance decisions. Extend the existing verification phase; do not start a second verification pipeline or run the same suite concurrently.

- Derive a check matrix from the requested behavior, changed code, affected contracts, risk and project rules. Distinguish targeted checks from required regression checks.
- Use repository-provided verification commands first. For the synthetic fixture use ./verify.ps1 from the root for locked restore, build and NUnit tests; use the actual project's documented equivalent elsewhere.
- Reuse fresh, trustworthy results for identical relevant inputs when the active workflow permits; rerun invalidated checks after code/config changes. Keep exact commands, exit codes, test counts and failure details.
- Inspect skipped/filtered tests, build warnings, and possible false greens (no tests discovered, stale binaries, wrong project). A process exit code alone does not establish acceptance.
- Inspect the final diff, including unintended files, and compare each requirement to direct evidence. For documentation-only changes, verify the relevant structure and content rather than claiming application tests were run.
- Mark checks passed, failed, skipped or not run; explain blockers. Report a failure to Harness for its existing correction/replanning mechanism. Never declare completion based on intention or prior results that no longer apply.

Handoff: acceptance criteria with evidence, commands/results, unresolved failures and remaining risks.
