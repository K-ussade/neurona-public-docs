# Architecture

## Purpose

This document defines the public documentation architecture for `neurona-public-docs`.

## Repository Architecture

| Layer | Paths | Role | Status |
| --- | --- | --- | --- |
| Public overview | `docs/public-overview.md` | High-level civic purpose and public documentation scope. | Scaffolded |
| Status and safety language | `docs/status-language.md`, `docs/safety-language.md` | Required public wording, non-claims, and reliance limits. | Scaffolded |
| Boundary controls | `docs/public-private-boundaries.md`, `docs/review-before-publishing.md` | Blocks hardware, security, telemetry, location, private, and sealed details. | Scaffolded |
| Graphs | `docs/graphs/*.md` | Public-safe system, boundary, report, and dependency diagrams. | Scaffolded |
| Templates | `templates/*.md` | Public overview, status update, and review checklist templates. | Scaffolded |
| Examples | `examples/*.md` | Synthetic public overview example only. | Scaffolded |
| Validation | `scripts/validate-neurona-public-docs.sh` | Checks structure, graph sections, status language, and sensitive-detail exclusions. | Scaffolded |

## Authority Model

Human Foundation governance, NEURONA program, security, privacy, safety, and publication review remain upstream. Codex can draft public-safe documentation, but Codex cannot approve release, disclose engineering details, publish status reports, or assert deployment.

## Public-Safe Design

This repository describes NEURONA only at the public documentation and civic-purpose layer. It intentionally excludes PCB details, mesh security details, exact node locations, deployment operations, endpoint behavior, private telemetry, operational coverage, vulnerability details, and sealed engineering.

## Dependencies

| Dependency | Role |
| --- | --- |
| `foundation-programs-public` | Public program context and status language. |
| `foundation-huggingface-index` | Planned NEURONA-related model, dataset, and Space index entries. |
| `foundation-spaces` | Planned Space scaffold standards. |
| `foundation-dataset-cards` | Dataset-card and sanitation requirements for any future public samples. |
| `civic-ai-safety-notes` | Safety and claim review standards. |

## Non-Claims

This architecture does not claim a live NEURONA deployment, public telemetry feed, model, dataset, Space, service, school, report, or outcome.
