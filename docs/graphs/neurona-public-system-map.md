# NEURONA Public System Map

## Purpose

This graph shows the public documentation system around NEURONA without exposing engineering, deployment, security, telemetry, or exact-location details.

## Mermaid Diagram

```mermaid
flowchart LR
  subgraph authority["Foundation Human Authority"]
    governance["Governance review"]:::foundation
    security["Security review"]:::private
    privacy["Privacy review"]:::private
    publication["Publication review"]:::foundation
  end

  subgraph repo["neurona-public-docs"]
    overview["Public overview"]:::public
    status["Status language"]:::public
    safety["Safety language"]:::public
    templates["Templates"]:::public
    examples["Synthetic examples"]:::public
    validator["Validation script"]:::workflow
  end

  subgraph future["Future Reviewed Public Artifacts"]
    reports["Public reports"]:::release
    model["Planned NEURONA model"]:::release
    dataset["Planned public samples dataset"]:::release
    space["Planned map demo Space"]:::release
  end

  governance --> overview
  security --> safety
  privacy --> status
  publication --> templates
  overview --> validator
  status --> validator
  safety --> validator
  templates --> examples
  validator --> reports
  reports -. release context after review .-> model
  reports -. release context after review .-> dataset
  reports -. release context after review .-> space

  classDef foundation fill:#fff3d7,stroke:#9a6b00,color:#463100;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef workflow fill:#f8fafc,stroke:#64748b,color:#1f2937;
```

## Interpretation Notes

- The repository is a public documentation layer only.
- Human security, privacy, and publication review remain upstream.
- Future model, dataset, and Space nodes remain planned until released public artifacts exist.

## Boundary Notes

- PCB details, mesh security details, exact node locations, deployment operations, private telemetry, donor data, student data, sealed YOSO-YAi LLC IP, and security-sensitive NEURONA operational details are excluded.
- The graph does not claim a live NEURONA deployment.

## Follow-Up Actions

- Add public URLs only after human review.
- Keep synthetic examples clearly labeled.
- Re-run validation after any status change.
