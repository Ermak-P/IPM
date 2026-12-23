---
name: ipm-systematic-debugging
description: Diagnose reproducible or intermittent IPM failures, failed builds/tests, regressions, exceptions and integration problems before proposing a fix.
---

# Systematic debugging in IPM

Use the active Harness/Superpowers debugging process when present; these are IPM-specific evidence expectations.

1. Record the observed symptom, expected behavior, failing command/test, relevant exception chain, and environment/version. Separate observations from hypotheses.
2. Reproduce using the smallest relevant command or NUnit test. Preserve existing user changes. If reproduction is impossible, state exactly why and collect non-invasive evidence.
3. Trace from the failed assertion or boundary through the relevant callers, inputs, state and dependencies. Use focused symbol/reference tools or logs rather than broad dumps.
4. Compare with a working path or known-good revision when available. Form a testable hypothesis and choose a discriminating check. Update the hypothesis after each result; do not repeat an unchanged failing action.
5. Identify the causal mechanism and propose the smallest correction that addresses it. Add a regression test covering the actual failure when feasible.
6. If evidence contradicts the plan or the issue spans a new boundary, report that fact and the next experiment to Harness. Do not silently expand scope, change branches, or invent a success state.

Handoff: symptom, reproduction, root cause or remaining uncertainty, supporting locations, regression test, and proposed fix. Do not suppress exceptions, weaken assertions or disable checks to hide a defect.
