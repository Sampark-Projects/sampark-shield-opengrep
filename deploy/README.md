# Sampark Shield, step by step

**1. Get the code**

```
git clone --branch release/qa https://github.com/Sampark-Projects/sampark-shield-opengrep.git
cd sampark-shield-opengrep
```

The code was pushed from Windows, so the repository lacks 39 source libraries, some file links and script permissions. The Docker build repairs this by running `deploy/prepare-source.sh`. Only if you build **without** Docker do you need to run `sh deploy/prepare-source.sh` yourself.

**2. Build the image**

```
docker build -f deploy/Dockerfile -t sampark-shield:2.2.0 .
```

The first build compiles everything and takes a long time. To also run the test suite during the build, add `--build-arg RUN_TESTS=yes`.

**3. Check the image**

```
docker run --rm sampark-shield:2.2.0 --version
```

The answer must be `2.2.0`. Then scan a small file that has a known problem:

```
mkdir -p /tmp/shield-check
echo 'eval(x)' > /tmp/shield-check/a.js
docker run --rm -v /tmp/shield-check:/src:ro sampark-shield:2.2.0 scan --config /rules --error .
echo $?
```

It must report one finding, and the exit code must be `1`.

**4. Push it to your registry**

```
docker tag sampark-shield:2.2.0 REGISTRY/sampark-shield:2.2.0
docker push REGISTRY/sampark-shield:2.2.0
```

Always keep this built image. Some libraries come from outside branches that can change, so a later build may not be identical.

**5. Add it to a pipeline.** Copy `deploy/ci-example.yml` to `.github/workflows/sampark-shield.yml` in the repository you want to scan, and replace `REGISTRY`. For other CI systems, run this in the checked-out code:

```
docker run --rm -v "$PWD:/src:ro" REGISTRY/sampark-shield:2.2.0 scan --config /rules --error .
```

| Option | What it does |
|---|---|
| `--error` | Exit code 1 when something is found, which fails the pipeline. Without it, findings do not fail the pipeline |
| `--baseline-commit <commit>` | Reports only problems that are new since that commit. Needs a writable folder: remove `:ro` and add `--user "$(id -u):$(id -g)" -e HOME=/tmp`, as in `ci-example.yml` |
| `--sarif` or `--json` | Machine-readable output. Add `> report.sarif` to save it |

**6. Use your own rules.** The image has only three example rules, in `deploy/rules`. They show that scanning works but do not protect a real project. Put your rule files in that folder and build again, or mount a folder with `-v /path/to/rules:/rules:ro`.

`--config auto` and `--config p/...` download rules from `semgrep.dev`. Those rules have their own license, so check it before using them.

Updates, rollback, problems and what was tested are in the full deployment guide. Ask Ashutosh for it.
