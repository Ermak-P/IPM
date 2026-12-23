---
name: ipm-context-management
description: Control context use during large-repository inspection, long DSH sessions, tool calls and local-model work while retaining essential evidence.
---

# Context management for IPM agents

Use when repository size, logs, tool outputs or a long session threatens working context.

- Start from the task, constraints and affected area. Prefer exact symbols, references, relevant files, focused searches and small line ranges over recursive content dumps. Use available code navigation and Knowledge tools if configured.
- Read the next smallest useful slice; keep only relevant signatures, invariants, evidence locations and diagnostics. Avoid repeatedly loading unchanged files and entire test/build logs.
- Load only skills needed for the current work. Do not inject all skill bodies into every prompt or repeat instructions already supplied by Harness.
- Before context pressure becomes critical, retain a compact handoff: goal and constraints, active plan/phase, changed paths, verified facts with locations, unresolved hypotheses, commands/results and next action.
- Use DSH's actual compaction/resume mechanisms if available and permitted. After compaction, recover the requirements and essential state before editing or claiming verification. Never invent an API, hard-coded token limit or context metric.
- Limit duplicate exploration across agents when Harness already manages assignments. Reuse valid evidence, but do not sacrifice verification correctness for token savings.

Outcome: a focused context and reproducible evidence pointers, not a second session state store.
