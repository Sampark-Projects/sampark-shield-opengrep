# Run scans

```bash
sampark-shield scan --config rules/ src/
```

Without a target, the current folder is scanned. `scan` is the default command, so you can leave it out.

## Choose rules

`--config` (short: `-c`) accepts:

| Value                                   | Rules                                                 |
| --------------------------------------- | ----------------------------------------------------- |
| `rules.yaml`                            | One file                                              |
| `rules/`                                | All `.yml` and `.yaml` files in a folder              |
| `https://example.com/rules.yaml`        | A file on the web                                     |
| `git+https://github.com/org/rules#v1.2` | A git repository, here at the tag `v1.2`              |
| `p/python`                              | A rule set of the public rule registry at semgrep.dev |
| `auto`                                  | Registry rules that fit your project                  |

`auto` sends the URL of your project to the registry. The other values do not.

Repeat the option to combine sources. If a rules repository also contains other YAML files, add `--skip-invalid-configs`.

To look for one pattern without a rule file:

```bash
sampark-shield scan -l python -e 'eval(...)' src/
```

## Choose files

In a git repository, files that git ignores are skipped. Use `--no-git-ignore` to scan them.

- `--include='*.py'` scans only matching files.
- `--exclude=tests` skips matching files and folders.
- `--force-exclude` also applies both to files that you name on the command line.
- `--max-target-bytes=2MB` changes the largest file size, which is 1 MB by default.

See [Ignore code](ignoring-code.md) for settings that you can keep in your project.

## Choose a report

| Option             | Format                          |
| ------------------ | ------------------------------- |
| `--text`           | Text for the terminal (default) |
| `--json`           | JSON                            |
| `--sarif`          | SARIF 2.1, for code scanning    |
| `--gitlab-sast`    | GitLab SAST                     |
| `--gitlab-secrets` | GitLab secret detection         |
| `--junit-xml`      | JUnit XML                       |
| `--emacs`, `--vim` | One line for each finding       |

`--output report.json` writes to a file. To get several formats from one scan, use the options that end in `-output`:

```bash
sampark-shield scan -c rules/ --sarif-output=scan.sarif --json-output=scan.json
```

The look of the text report is set with `--skin=simple`, `--skin=vivid` or `--skin=legacy`. Set `NO_COLOR=1` to turn colors
off.

## Follow data

Taint rules track untrusted data from where it enters to where it can do harm.

- `--taint-intrafile` follows data through the functions of one file.
- `--enable-interfile` follows it across files, for rules that ask for it with `interfile: true`.
- `--dataflow-traces` prints the path that the data takes.

## Report only new findings

```bash
sampark-shield scan -c rules/ --baseline-commit main
```

Findings that already exist at that commit are left out. Stage or commit your changes first, because the scan stops when there are unstaged changes.

## Apply fixes

`--autofix` writes the fixes of your rules to the files. Add `--dryrun` to see the result first. Commit your work before you
apply fixes.

## Limits

| Option                | Default            | Limits                                   |
| --------------------- | ------------------ | ---------------------------------------- |
| `--timeout`           | 5 seconds          | One rule on one file                     |
| `--timeout-threshold` | 3                  | Timeouts before a file is skipped        |
| `--max-memory`        | none               | Memory in MiB for one rule on one file   |
| `--jobs`              | all cores, up to 16 | Cores that are used                     |
| `--interfile-timeout` | none               | Cross-file analysis of one rule, seconds |

## Exit codes

| Code | Meaning                                                    |
| ---- | ---------------------------------------------------------- |
| 0    | The scan finished. Findings do not change this by default. |
| 1    | There are findings, and `--error` was given.               |
| 2    | A fatal error, such as an unknown option.                  |

`sampark-shield scan --help` lists all options and codes.
