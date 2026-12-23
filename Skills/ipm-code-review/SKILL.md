---
name: ipm-code-review
description: Review IPM plans or code diffs for correctness, requirements, architectural boundaries, regression risks, security, performance and test gaps.
---

# IPM code review

Use for a requested review or the Harness review phase. Review the actual plan/diff and its relevant callers/tests, not a summary alone.

- Establish review scope and acceptance requirements. Separate pre-existing unrelated issues from regressions introduced by this change.
- Check business invariants, edge cases, error paths, state changes, public/API compatibility, dependency direction, cancellation and concurrency where applicable.
- Inspect data handling, security boundaries, resource lifetime and performance only where the change can affect them. Flag credible failure mechanisms, not speculative style complaints.
- Map behavior changes to NUnit coverage. Verify that assertions detect the intended regression and that test doubles do not conceal the failure.
- Confirm no unrelated user changes were overwritten and no unnecessary abstractions, packages or duplicated logic were introduced.
- Report actionable findings in severity order (P0 acceptance blocker, P1 material risk, P2 improvement); include file/symbol or line, concrete scenario, expected vs actual behavior, evidence and a minimal correction. Mark hypotheses as such. If there are no findings, state what was reviewed and what was not verified.

Do not modify files during a review-only task. Return findings to the existing Harness correction loop; the skill neither approves the plan nor changes workflow phases.
