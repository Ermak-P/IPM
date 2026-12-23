---
name: ipm-knowledge-management
description: Retrieve and verify architectural or business knowledge before IPM work and capture durable, evidence-backed learning through the configured knowledge process.
---

# Knowledge management in IPM

Use when architecture, business rules, cross-module behavior, or durable learning affects a task.

- Identify the current repository and active knowledge configuration. If .ai exists, read .ai/README.md and only the relevant canonical records and lifecycle guidance. In the synthetic fixture .ai is the canonical architecture store; Stage 1 has no automatic source scanning or MCP population.
- If Knowledge MCP is configured, discover its actual tools and capabilities. Use a scoped query and source freshness information. Trigger or request the supported refresh before the first knowledge-dependent task when relevant sources changed, according to project policy. Never assume read-only tools can write.
- Validate important results against current source, tests, approved requirements, or authoritative records. Treat inferred or stale knowledge as a lead, not proof. Record contradictions or missing evidence rather than inventing facts.
- During Harness Discovery/Learning, report only durable new or changed facts, decisions or open questions from the work, with precise evidence and confidence. Preserve existing IDs and update through the approved workflow; do not create duplicated stores or write directly to a managed database.
- With .ai, follow its evidence/status rules. Business rules require authoritative evidence; direct technical evidence alone does not confirm them. Structural validation is not truth verification. Run the documented validator only when relevant and permitted.
- If tools or knowledge are missing/unavailable, use source and tests, report the limitation and route learning through the supported mechanism. Do not block unrelated work solely because optional retrieval failed.

Handoff: claim or question, source locations, evidence strength, freshness and any proposed knowledge update. Do not replace Harness Discovery or run a second learning phase.
