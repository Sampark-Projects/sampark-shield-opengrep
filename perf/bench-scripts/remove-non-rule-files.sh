#!/usr/bin/env sh

set -eu

rm -f \
  sampark-shield-rules/stats/web_frameworks.yml \
  sampark-shield-rules/stats/cwe_to_metacategory.yml \
  sampark-shield-rules/stats/metacategory_to_support_tier.yml \
  sampark-shield-rules/.github/stale.yml \
  sampark-shield-rules/.github/workflows/semgrep-rule-lints.yaml \
  sampark-shield-rules/.github/workflows/validate-registry-metadata.yaml \
  sampark-shield-rules/.github/workflows/semgrep-rules-test.yml \
  sampark-shield-rules/.github/workflows/pre-commit.yml \
  sampark-shield-rules/template.yaml \
  sampark-shield-rules/.pre-commit-config.yaml
