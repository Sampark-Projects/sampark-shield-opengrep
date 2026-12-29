#!/usr/bin/env sh

set -eu

rg -l 'mode: taint' sampark-shield-rules -g '**/*.yaml' \
  | sed 's|^sampark-shield-rules/||' \
  | rsync -av --files-from=- sampark-shield-rules/ sampark-shield-rules-taint/
