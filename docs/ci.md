# Use it in CI

`sampark-shield ci` finds out which CI system it runs on. In a pull or merge request, it reports only the findings that the
request adds. In other runs it reports everything.

It exits with code 1 when there are blocking findings. Run it from the root of the repository.

## GitHub Actions

```yaml
name: Sampark Shield
on:
  pull_request:
  push:
    branches: [main]

jobs:
  scan:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v4
      - run: curl -fsSL https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.sh | bash
      - run: ~/.sampark-shield/cli/latest/sampark-shield ci --config rules/
        env:
          GH_TOKEN: ${{ github.token }}
```

`GH_TOKEN` is optional. With it, the start of the pull request is read from the GitHub API, which is faster than fetching
the history.

## GitLab CI

```yaml
sampark-shield:
  image: ubuntu:24.04
  before_script:
    - apt-get update && apt-get install -y curl git
    - curl -fsSL https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.sh | bash
  script:
    - ~/.sampark-shield/cli/latest/sampark-shield ci --config rules/ --gitlab-sast-output=gl-sast-report.json
  artifacts:
    reports:
      sast: gl-sast-report.json
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
```

Azure Pipelines, Bitbucket, Buildkite, CircleCI, Jenkins and Travis CI are detected too.

## Other CI systems

Use `scan` and choose the commit to compare with:

```bash
sampark-shield scan --config rules/ --baseline-commit origin/main --error
```

## Before each commit

With [pre-commit](https://pre-commit.com), after installing Sampark Shield:

```yaml
repos:
  - repo: https://github.com/TODO_GITHUB_ORG/sampark-shield
    rev: v2.2.0
    hooks:
      - id: sampark-shield
        args: ["--config", "rules/", "--error", "--quiet"]
```

## Useful settings

- `--audit-on push` reports findings of push runs without failing the job.
- `--no-suppress-errors` fails the job when the scan itself has an error.

Repository name, branch and commit can be overridden. See
[Environment variables](environment-variables.md#ci).
