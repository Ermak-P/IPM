---
name: ipm-test-driven-development
description: Add or change C# behavior and regression coverage with NUnit while respecting the existing TDD Enforcer and repository test conventions.
---

# NUnit TDD in IPM

Apply to behavior-changing work and bug fixes. For existing TDD Enforcer/Superpowers workflows, follow their Red/Green/Refactor control; do not create a parallel state machine, nested Git repository or alternate runner.

- Translate the requirement into an observable contract. Choose the narrowest useful unit, integration or contract test; locate nearby NUnit fixtures and existing assertion style.
- Red: write a focused test that would fail for the targeted missing behavior. Execute it through the configured repository command. Confirm the failure is the intended assertion/behavior, not an unrelated build, environment or discovery failure.
- Green: implement the smallest correct change; run the same test and verify it passes. Add relevant boundary, negative, invariant or state-transition cases when risk warrants.
- Refactor: simplify without changing the proved behavior. Rerun affected tests; send broader verification to the existing Harness phase.
- Prefer deterministic setup, public observable behavior, meaningful names and useful assertions. Test real contracts rather than mocking the implementation; use the established in-memory fixtures or test infrastructure.
- Do not weaken unrelated checks, skip tests, change production behavior just for testability, or add explanatory assertion text that repeats obvious facts. No VSTest-specific setup or command unless the repository explicitly requires that tooling.

Handoff: requirement -> NUnit test names -> red/green evidence; state if Red was not reproducible or TDD did not apply.
