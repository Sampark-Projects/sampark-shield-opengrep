# Use it in CI

`sampark-shield ci` finds out which CI system it runs on. In a pull or merge request, it reports only the findings that the
request adds. In other runs it reports everything.

It exits with code 1 when there are blocking findings. Run it from the root of the repository.

There is no public download yet, so the examples use your own Docker image. Build it and push it to your container registry
first, as described in [deploy/README.md](../deploy/README.md). Replace `REGISTRY` with the address of that registry. Log in
to it first if the image is private.

## GitHub Actions

```yaml
name: Sampark Shield
on: [pull_request]
permissions:
  contents: read
jobs:
  scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - name: Scan the changes of this pull request
        run: |
          docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$PWD:/src" REGISTRY/sampark-shield:2.2.0 \
            scan --config /rules --error --baseline-commit "${{ github.event.pull_request.base.sha }}" .
```

`/rules` holds the rules inside the image. To use rules from your repository, pass their folder instead, for example
`--config rules/`.

## GitLab CI

```yaml
sampark-shield:
  image:
    name: REGISTRY/sampark-shield:2.2.0
    entrypoint: [""]
  script:
    - sampark-shield ci --config rules/ --gitlab-sast-output=gl-sast-report.json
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
