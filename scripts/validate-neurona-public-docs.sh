#!/usr/bin/env bash
set -u

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_files=(
  "README.md"
  "AGENTS.md"
  "CONTRIBUTING.md"
  "SECURITY.md"
  "CHANGELOG.md"
  "docs/architecture.md"
  "docs/public-overview.md"
  "docs/public-private-boundaries.md"
  "docs/status-language.md"
  "docs/safety-language.md"
  "docs/review-before-publishing.md"
  "docs/graphs/neurona-public-system-map.md"
  "docs/graphs/public-private-boundary-map.md"
  "docs/graphs/report-flow-map.md"
  "docs/graphs/dependency-boundary-map.md"
  "templates/public-overview.template.md"
  "templates/public-status-update.template.md"
  "templates/review-checklist.template.md"
  "examples/README.md"
  "examples/synthetic-public-overview-example.md"
  "scripts/validate-neurona-public-docs.sh"
)

required_graph_sections=(
  "## Purpose"
  "## Mermaid Diagram"
  "## Interpretation Notes"
  "## Boundary Notes"
  "## Follow-Up Actions"
)

missing=0

printf "NEURONA Public Docs Validation\n"
printf "Root: %s\n\n" "$ROOT_DIR"

for file in "${required_files[@]}"; do
  if [ -f "$ROOT_DIR/$file" ]; then
    printf "PASS  %s\n" "$file"
  else
    printf "FAIL  %s\n" "$file"
    missing=$((missing + 1))
  fi
done

printf "\nGraph Structure Checks\n"

for graph in "$ROOT_DIR"/docs/graphs/*.md; do
  [ -f "$graph" ] || continue
  rel="${graph#$ROOT_DIR/}"
  for section in "${required_graph_sections[@]}"; do
    if grep -qF "$section" "$graph"; then
      printf "PASS  %s contains %s\n" "$rel" "$section"
    else
      printf "FAIL  %s missing %s\n" "$rel" "$section"
      missing=$((missing + 1))
    fi
  done
done

printf "\nStatus Language Checks\n"

for term in "Planned" "Scaffolded" "Released" "Paused" "Deprecated" "Private / Not public"; do
  if grep -R "$term" "$ROOT_DIR"/README.md "$ROOT_DIR"/docs "$ROOT_DIR"/templates >/dev/null; then
    printf "PASS  status language includes %s\n" "$term"
  else
    printf "FAIL  status language missing %s\n" "$term"
    missing=$((missing + 1))
  fi
done

printf "\nNEURONA Boundary Checks\n"

for file in "$ROOT_DIR"/README.md "$ROOT_DIR"/AGENTS.md "$ROOT_DIR"/docs/public-private-boundaries.md "$ROOT_DIR"/docs/safety-language.md "$ROOT_DIR"/examples/synthetic-public-overview-example.md; do
  rel="${file#$ROOT_DIR/}"
  if grep -qF "PCB details" "$file" && grep -qF "mesh security details" "$file" && grep -qF "exact node locations" "$file" && grep -qF "private telemetry" "$file" && grep -qF "sealed YOSO-YAi LLC IP" "$file"; then
    printf "PASS  %s contains required NEURONA boundary exclusions\n" "$rel"
  else
    printf "FAIL  %s missing required NEURONA boundary exclusions\n" "$rel"
    missing=$((missing + 1))
  fi
done

printf "\nGeneral Boundary Checks\n"

for file in "$ROOT_DIR"/README.md "$ROOT_DIR"/docs/public-private-boundaries.md "$ROOT_DIR"/examples/synthetic-public-overview-example.md; do
  rel="${file#$ROOT_DIR/}"
  if grep -qF "donor data" "$file" && grep -qF "student data" "$file" && grep -qF "security-sensitive NEURONA operational details" "$file"; then
    printf "PASS  %s contains required public/private exclusions\n" "$rel"
  else
    printf "FAIL  %s missing required public/private exclusions\n" "$rel"
    missing=$((missing + 1))
  fi
done

printf "\nSynthetic Example Checks\n"

if grep -Eiq "synthetic|not released|not real" "$ROOT_DIR/examples/synthetic-public-overview-example.md"; then
  printf "PASS  examples/synthetic-public-overview-example.md is clearly synthetic/not released\n"
else
  printf "FAIL  examples/synthetic-public-overview-example.md lacks synthetic non-claim language\n"
  missing=$((missing + 1))
fi

if [ "$missing" -eq 0 ]; then
  printf "\nResult: PASS - NEURONA public docs repository is complete.\n"
  exit 0
fi

printf "\nResult: FAIL - %s required check(s) failed.\n" "$missing"
exit 1
