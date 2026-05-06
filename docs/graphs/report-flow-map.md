# Report Flow Map

## Purpose

This graph shows how a future NEURONA public report would move through review before publication.

## Mermaid Diagram

```mermaid
flowchart LR
  draft["Draft public status update"]:::workflow --> status["Status label"]:::public
  status --> security["Security review"]:::private
  security --> privacy["Privacy and telemetry review"]:::private
  privacy --> claims["Claim and evidence review"]:::workflow
  claims --> publication["Human publication approval"]:::foundation
  publication --> report["Released public report"]:::release
  security --> blocked["Block if sensitive operational detail appears"]:::sealed
  privacy --> private["Private / Not public if telemetry or personal data appears"]:::private
  claims --> planned["Use planned/scaffolded wording if evidence is missing"]:::public

  classDef foundation fill:#fff3d7,stroke:#9a6b00,color:#463100;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef sealed fill:#fff1f2,stroke:#be123c,stroke-width:2px,color:#5f0715;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef workflow fill:#f8fafc,stroke:#64748b,color:#1f2937;
```

## Interpretation Notes

- Security review precedes public NEURONA status language.
- Missing evidence keeps the update planned or scaffolded.
- Released reports require human publication approval and public artifact evidence.

## Boundary Notes

- Reports must not expose PCB details, mesh security details, exact node locations, deployment operations, private telemetry, donor data, student data, sealed IP, or security-sensitive NEURONA operational details.
- Report review records may remain private.

## Follow-Up Actions

- Use `foundation-public-reports` templates for future public reports.
- Add report links only after approval.
