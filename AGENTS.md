# AGENTS.md

This file governs Codex work inside `neurona-public-docs`.

## Repository Role

`neurona-public-docs` is a public-safe NEURONA documentation scaffold. It is not a hardware repository, PCB repository, mesh security repository, deployment repository, telemetry repository, operations runbook, or sealed engineering source.

## Authority

- The 218 Network Foundation owns Foundation NEURONA public documentation.
- Human Foundation governance, NEURONA program, security, privacy, safety, and publication authority remains upstream.
- Codex may draft public overview language, status language, templates, synthetic examples, Mermaid diagrams, and validation checks.
- Codex is not security, deployment, engineering, data, release, or publication authority.

## Public Boundary

Allowed:

- high-level civic purpose;
- public overview language;
- public status vocabulary;
- safety and reliance boundaries;
- review checklists;
- synthetic examples;
- public-safe Mermaid diagrams.

Forbidden:

- PCB details;
- mesh security details;
- exact node locations;
- exact sensitive infrastructure locations;
- deployment operations;
- endpoint behavior;
- private telemetry;
- operational coverage, vulnerability, or routing detail;
- donor data;
- student data;
- volunteer private data;
- private Foundation operations;
- customer data;
- private training corpora;
- model weights;
- dataset files;
- sealed YOSO-YAi LLC IP;
- secrets, tokens, and API keys;
- unsupported claims about NEURONA deployments, models, datasets, Spaces, public telemetry, schools, services, outcomes, or impact.

## Writing Rules

- Label every item as planned, scaffolded, released, paused, deprecated, or private/not-public.
- Keep language high-level, civic, and public-safe.
- Do not infer that deployments exist.
- Do not publish screenshots, maps, logs, generated outputs, or summaries that reveal sensitive operational detail.
- Update graphs when public report flow, dependency boundary, or status behavior changes.

## Validation

Before final response after edits:

1. Run `scripts/validate-neurona-public-docs.sh`.
2. Check `git status --short`.
3. State validation result and residual human review needs.
