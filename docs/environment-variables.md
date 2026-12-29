# Environment variables

An option on the command line always wins over a variable. An empty variable counts as not set.

## Scans

| Variable                         | Same as                            |
| -------------------------------- | ---------------------------------- |
| `SAMPARK_SHIELD_RULES`           | `--config`. Separate with spaces.  |
| `SAMPARK_SHIELD_TIMEOUT`         | `--timeout`                        |
| `SAMPARK_SHIELD_BASELINE_COMMIT` | `--baseline-commit`                |
| `SAMPARK_SHIELD_BASELINE_REF`    | `--baseline-commit`                |

## Output

| Variable                     | Effect                                                |
| ---------------------------- | ----------------------------------------------------- |
| `SAMPARK_SHIELD_SKIN`        | Look of the text report: `simple`, `vivid`, `legacy`  |
| `NO_COLOR`                   | Turns colors off when set to any value                |
| `SAMPARK_SHIELD_FORCE_COLOR` | Uses colors even when the output is not a terminal    |
| `SAMPARK_SHIELD_LOG_FILE`    | Also writes the log to this file                      |
| `SAMPARK_SHIELD_LOG_LEVEL`   | Log level, for example `debug`                        |
| `SAMPARK_SHIELD_LOG_SRCS`    | Shows debug messages only from these parts            |

## Rule registry

| Variable             | Effect                                                 |
| -------------------- | ------------------------------------------------------ |
| `SAMPARK_SHIELD_URL` | Address of the rule registry, for a mirror of your own |

## CI

These replace what `sampark-shield ci` detects:

| Variable                           | Value                                            |
| ---------------------------------- | ------------------------------------------------ |
| `SAMPARK_SHIELD_REPO_NAME`         | Name of the repository                           |
| `SAMPARK_SHIELD_REPO_DISPLAY_NAME` | Name to show, for example for a part of a monorepo |
| `SAMPARK_SHIELD_REPO_URL`          | Address of the repository                        |
| `SAMPARK_SHIELD_BRANCH`            | Branch. Not used on GitLab CI.                   |
| `SAMPARK_SHIELD_COMMIT`            | Commit id, tag or branch                         |
| `SAMPARK_SHIELD_PR_ID`             | Number of the pull request                       |
| `SAMPARK_SHIELD_PR_TITLE`          | Title of the pull request                        |
| `SAMPARK_SHIELD_JOB_URL`           | Address of the CI job                            |
| `SAMPARK_SHIELD_AUDIT_ON`          | `--audit-on`. Separate with spaces.              |
| `SAMPARK_SHIELD_SUPPRESS_ERRORS`   | `true` or `false`, as `--suppress-errors`        |
| `GH_TOKEN`                         | GitHub token to read the start of a pull request |

## Installer

| Variable                          | Effect                                         |
| --------------------------------- | ---------------------------------------------- |
| `SAMPARK_SHIELD_SKIP_BINARY_TEST` | `1` skips the test run after the installation  |
