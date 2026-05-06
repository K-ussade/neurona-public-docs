# Public Private Boundaries

## Purpose

This document defines the NEURONA public documentation boundary.

## Allowed Public Material

| Material | Status Requirement |
| --- | --- |
| High-level civic purpose | Planned, scaffolded, released, paused, deprecated, or private/not-public. |
| Public overview language | Scaffolded or released after review. |
| Status vocabulary | Scaffolded. |
| Safety language | Scaffolded. |
| Synthetic examples | Must be labeled synthetic and not real telemetry, operations, or deployment records. |
| Public-safe diagrams | Must avoid hardware, security, exact-location, telemetry, and deployment detail. |
| Reviewed public report links | Released only with human publication review. |

## Forbidden Material

This repository must not include:

- PCB details;
- mesh security details;
- exact node locations;
- exact sensitive infrastructure locations;
- deployment operations;
- endpoint behavior;
- private telemetry;
- operational coverage, vulnerability, or routing detail;
- security-sensitive NEURONA operational details;
- donor data;
- student data;
- school private data;
- volunteer private data;
- private Foundation operations;
- customer data;
- private training corpora;
- model weights;
- dataset files;
- sealed YOSO-YAi LLC IP;
- secrets, tokens, or API keys.

## Public Status Rule

Do not say a NEURONA deployment, public telemetry feed, model, dataset, Space, service, school, or report is live unless a reviewed public artifact exists and is linked.

## Generated Output Rule

Screenshots, logs, maps, generated summaries, and examples inherit the boundary of their inputs. If inputs are private, sensitive, or sealed, outputs are private/not-public until reviewed.
