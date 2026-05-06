# Public Private Boundary Map

## Purpose

This graph separates public NEURONA documentation from private, sealed, and blocked NEURONA material.

## Mermaid Diagram

```mermaid
flowchart TB
  subgraph public["Allowed Public Documentation"]
    overview["High-level overview"]:::public
    status["Status language"]:::public
    safety["Safety language"]:::public
    reports["Reviewed public report structure"]:::public
    synthetic["Synthetic examples"]:::public
  end

  subgraph private["Private / Not Public"]
    operations["Deployment operations"]:::private
    telemetry["Private telemetry"]:::private
    endpoints["Endpoint behavior"]:::private
    locations["Exact node locations"]:::private
    foundationOps["Private Foundation operations"]:::private
  end

  subgraph sealed["Sealed Or Blocked"]
    pcb["PCB details"]:::sealed
    mesh["Mesh security details"]:::sealed
    vulnerabilities["Coverage or vulnerability detail"]:::sealed
    ip["Sealed YOSO-YAi LLC IP"]:::sealed
    corpora["Private training corpora"]:::sealed
    secrets["Secrets and tokens"]:::sealed
  end

  operations -. blocked .-> public
  telemetry -. blocked .-> public
  endpoints -. blocked .-> public
  locations -. blocked .-> public
  foundationOps -. blocked .-> public
  pcb -. blocked .-> public
  mesh -. blocked .-> public
  vulnerabilities -. blocked .-> public
  ip -. blocked .-> public
  corpora -. blocked .-> public
  secrets -. blocked .-> public

  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef sealed fill:#fff1f2,stroke:#be123c,stroke-width:2px,color:#5f0715;
```

## Interpretation Notes

- Public documentation stays at the overview, status, safety, report-structure, and synthetic-example layer.
- Operational and sealed engineering material is blocked from public docs.
- Blocked material cannot be made public by paraphrase, screenshot, map, log, or generated summary.

## Boundary Notes

- Donor data, student data, school private data, volunteer data, customer data, private operations, private telemetry, exact sensitive infrastructure locations, sealed YOSO-YAi LLC IP, and security-sensitive NEURONA operational details are forbidden.

## Follow-Up Actions

- Add path-level boundary rules if real public reports are introduced.
- Require security review before public maps or samples.
