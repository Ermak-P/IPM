---
name: ipm-dotnet-development
description: Implement or refactor C# and .NET behavior in IPM; follow existing architecture, SDK settings, public contracts and NUnit tests.
---

# .NET development in IPM

Apply during implementation or refactoring, not for routine documentation edits.

- Read applicable AGENTS.md, project rules, the relevant .csproj, shared build properties and nearby code/tests. Use the installed SDK and actual project settings; do not introduce a new framework or package without need.
- Respect existing boundaries and dependencies. In the synthetic fixture, Domain owns invariants, Application orchestrates use cases, Infrastructure implements storage/adapters, and Api exposes contracts. Verify the real project's boundaries before applying that mapping elsewhere.
- Keep changes small and cohesive; reuse established patterns. Preserve public interfaces, serialization, error semantics and behavior outside the requested scope unless an approved requirement changes them.
- Verify nullable annotations, async/cancellation behavior, resource lifetime, concurrency assumptions and failure paths where relevant. Keep namespace consistent with project conventions and file location.
- Prefer explicit invariants and meaningful names. Add XML documentation or comments for non-obvious contracts or reasons, not descriptions of obvious statements.
- Use the existing build and NUnit test setup; do not add a different test runner or unnecessary dependencies. Keep warnings enabled.

Handoff: list changed contracts, relevant files, and the targeted checks needed by the verification phase. Do not run a separate workflow or override Harness phase control.
