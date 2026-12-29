#! /usr/bin/env bash
# Modified by Sampark Softwares Pvt Ltd on 2026-12-26: changed for Sampark Shield. See THIRD_PARTY_NOTICES.md.

# Coupling: If you update this script, you likely also want
# to update run-pro-benchmarks.sh in the pro repo.

# You may also need to update the comment in perf/README.md

set -e

config_path=perf/configs/ci_small_repos.yaml
echo $config_path

# The baseline is the latest released Sampark Shield. install.sh installs it under
# $HOME/.sampark-shield/cli, so HOME points at a directory of the run and the
# release is on the PATH of the baseline runs only.
baseline_home=$PWD/baseline-install
mkdir -p "$baseline_home"
HOME="$baseline_home" ./install.sh
baseline_bin=$baseline_home/.sampark-shield/cli/latest

# Run timing benchmark
(
  export PATH=$baseline_bin:$PATH
  sampark-shield --version
  python3 perf/run-benchmarks --config $config_path --std-only --save-to baseline_timing1.json --no-time
  jq . baseline_timing1.json
  python3 perf/run-benchmarks --config $config_path --std-only --save-to baseline_timing2.json --no-time
  jq . baseline_timing2.json
)

# the latest benchmarks run the 'sampark-shield' of bin/
export PATH=$PWD/bin:$PATH

# Run latest timing benchmark
sampark-shield --version
sampark-shield --core -version
python3 perf/run-benchmarks --config $config_path --std-only --save-to timing1.json
jq . timing1.json
python3 perf/run-benchmarks --config $config_path --std-only --trace --save-to timing2.json --save-findings-to ci_small_repos_findings.json
jq . timing2.json
jq . ci_small_repos_findings.json

# Compare timing infos
perf/compare-perf baseline_timing1.json baseline_timing2.json timing1.json timing2.json "$1" "$2"
perf/compare-bench-findings ci_small_repos_findings.json

# Remove generated files
rm baseline_timing1.json
rm baseline_timing2.json
rm ci_small_repos_findings.json
rm timing1.json
rm timing2.json
rm -r "$baseline_home"
