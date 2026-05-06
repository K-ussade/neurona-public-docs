# Dependency Boundary Map

## Purpose

This graph shows how NEURONA public docs can connect to planned model, dataset, and Space companions while preserving security and release boundaries.

## Mermaid Diagram

```mermaid
flowchart LR
  subgraph docs["Public Documentation"]
    neuronaDocs["neurona-public-docs"]:::public
    programs["foundation-programs-public"]:::foundation
    safety["civic-ai-safety-notes"]:::public
  end

  subgraph companions["GitHub Companion Standards"]
    modelCards["foundation-model-cards"]:::public
    datasetCards["foundation-dataset-cards"]:::public
    spaces["foundation-spaces"]:::public
    index["foundation-huggingface-index"]:::public
  end

  subgraph plannedHF["Planned Hugging Face Artifacts"]
    model["neurona-status-summarizer"]:::release
    dataset["neurona-public-telemetry-samples"]:::release
    space["neurona-map-demo"]:::release
  end

  subgraph gate["Security Release Gate"]
    security["Security review"]:::private
    privacy["Privacy review"]:::private
    approval["Human release approval"]:::foundation
  end

  programs --> neuronaDocs
  safety --> neuronaDocs
  neuronaDocs --> modelCards
  neuronaDocs --> datasetCards
  neuronaDocs --> spaces
  modelCards --> index
  datasetCards --> index
  spaces --> index
  index --> security
  security --> privacy
  privacy --> approval
  approval --> model
  approval --> dataset
  approval --> space

  classDef foundation fill:#fff3d7,stroke:#9a6b00,color:#463100;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
```

## Interpretation Notes

- NEURONA public docs provide context, not release approval.
- Planned model, dataset, and Space nodes remain unreleased until the security release gate passes.
- GitHub companion standards are required before Hugging Face links can claim release.

## Boundary Notes

- No dependency link authorizes PCB details, mesh security details, exact node locations, private telemetry, deployment operations, or sealed IP disclosure.
- Hugging Face is release-only, not a private development or telemetry staging surface.

## Follow-Up Actions

- Keep planned Hugging Face entries aligned with `foundation-huggingface-index`.
- Add exact URLs only after release approval.
