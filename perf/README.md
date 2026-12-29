# Benchmarks

This folder is for running realistic benchmarks of Sampark Shield, as opposed to more focused tests.

## Requirements

The `sampark-shield` command must be available, as well as generic development
tools including git and python3.

If you want to use the --plot-benchmarks option, you will need to install the
tk package, as well as pip install the matplotlib and pandas Python libraries.

## Architecture

Each benchmark has a name. For each benchmark, we run the standard
commands as well as variants which disable or enable certain
optimizations.

The workspace looks like this:

```
.
├── bench
│   ├── dummy
│   │   ├── input
│   │   │   ├── dummy
│   │   │   ├── rules
│   │   │       └── exec.yaml
│   │   │   ├── targets
│   │   │           ├── hello.js
│   │   │           └── malformed.js
│   │   └── prep
│   └── njs
│       ├── input
│       │   ├── juice-shop/ (lots of files)
│       │   └── njsscan/ (lots of files)
│       └── prep
├── rules
|   └── semgrep_fast.yml
├── configs
|   └── ci_medium_repos.yaml
|
├── Makefile
├── README.md
└── run-benchmarks
```

The number of parallel jobs is the maximum number of logical CPUs
offered by the host as is the default for `sampark-shield`.

## Manual operation

Read and use the Makefile or call `./run-benchmarks` directly.
The bare `make` command will use the local `sampark-shield` command and
overall is safe to use.

```
$ make
```


## Reproducing the CI benchmarks

To reproduce the benchmarks as run in CI, see the toplevel Makefile.
(Updates to this header should be reflected in the comment in that file.)

The benchmarks run in CI run three scripts (see `scripts/run-benchmarks.sh`):

1. `perf/run-benchmarks` -- runs with the latest released Sampark Shield, installed
   by the toplevel `install.sh` under a scratch directory of the run, and then
   with the `bin/sampark-shield` of the build
2. `perf/compare-perf` -- this checks how much the benchmarks deviate by
   and posts an update if it increases by a lot or a little
3. `perf/compare-bench-findings` -- this checks the findings to confirm
   that they are still the same as the expected snapshots

For local debugging, it is often easiest to run just the `perf/run-benchmarks`
command in `scripts/run-benchmarks.sh`. It calls the `sampark-shield` of the PATH
with the system `python3`, so put `bin` on the PATH first:

```
$ PATH=$PWD/bin:$PATH python3 perf/run-benchmarks --config perf/configs/ci_small_repos.yaml --std-only
```

## Modifying what benchmarks are run

The benchmarks to run are controlled by the configs, which reside in `perf/configs`.
Below is an example config:

```
runs:
  - name: zulip # zulip rules on zulip
    repos:
      - url: https://github.com/zulip/zulip
        commit_hash: 829f9272d2c4299a0c0a37a09802248d8136c0a8
    rule_configs:
      - rules/zulip/semgrep.yml
    opts: [--fast]
```

The opts are the command line arguments passed to Semgrep.

In addition, it is possible to compare multiple versions of Semgrep by modifying
`SEMGREP_VARIANTS` and not including the flag `--std-only`. For instance, if you
made a version of Semgrep that ran with a matching cache (`--matching-cache`) and
one without (`--no-matching-cache`), you could run both by adding them to the
`SEMGREP_VARIANTS`. You can also include engine options in the same way
(see `variant.py`).

If you have multiple variants and are running locally, you can easily compare the
effect visually by adding `--plot-benchmarks`.
