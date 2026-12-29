# Sampark Shield, step by step

**The quick way: one command**

```
git clone --branch release/qa https://github.com/Sampark-Projects/sampark-shield-opengrep.git
cd sampark-shield-opengrep
sh deploy/deploy.sh
```

It builds and checks the image without asking anything. To scan a folder, run `sh deploy/scan.sh /path/to/code`. The steps below do the same by hand.

**1. Get the code**

```
git clone --branch release/qa https://github.com/Sampark-Projects/sampark-shield-opengrep.git
cd sampark-shield-opengrep
```

The code was pushed from Windows, so the repository lacks 39 source libraries, some file links and script permissions. The Docker build repairs this by running `deploy/prepare-source.sh`. Only if you build **without** Docker do you need to run `sh deploy/prepare-source.sh` yourself.

**2. Fill in the settings**

```
cp deploy/.env.example deploy/.env
nano deploy/.env
```

| Setting | Meaning |
|---|---|
| `SCAN_DIR` | Full path of the code to scan |
| `RULES_DIR` | Folder with your rules. The default is `deploy/rules` |
| `REGISTRY` | Your container registry with a slash at the end, for example `registry.example.com/tools/`. Leave it empty to use the image only on this server |
| `TAG` | Version of the image, `2.2.0` |

**3. Build the image**

```
docker compose -f deploy/docker-compose.yml build
```

The first build compiles everything and takes a long time.

**4. Check it, scan and share it**

```
sh deploy/check.sh                                          # add the image name if you set REGISTRY
docker compose -f deploy/docker-compose.yml run --rm scan   # scans SCAN_DIR
docker compose -f deploy/docker-compose.yml push            # only if REGISTRY is set
```

The check must end with `All checks passed.` The scan ends with exit code 0 when nothing is found and 1 when it finds something.

The container runs one scan and then stops, so `up -d` is not used for Shield. Files in the scanned folder must be readable by all users.

Always keep the built image. Some libraries come from outside branches that can change, so a later build may not be identical.

**5. Add it to a pipeline.** Copy `deploy/ci-example.yml` to `.github/workflows/sampark-shield.yml` in the repository you want to scan, and replace `REGISTRY`. For other CI systems, run this in the checked-out code:

```
docker run --rm -v "$PWD:/src:ro" REGISTRY/sampark-shield:2.2.0 scan --config /rules --error .
```

| Option | What it does |
|---|---|
| `--error` | Exit code 1 when something is found, which fails the pipeline. Without it, findings do not fail the pipeline |
| `--baseline-commit <commit>` | Reports only problems that are new since that commit. Needs a writable folder: remove `:ro` and add `--user "$(id -u):$(id -g)" -e HOME=/tmp`, as in `ci-example.yml` |
| `--sarif` or `--json` | Machine-readable output. Add `> report.sarif` to save it |

**6. Use your own rules.** The image has only three example rules, in `deploy/rules`. They show that scanning works but do not protect a real project. Set `RULES_DIR` to your own folder, or put your files in `deploy/rules` and build again so that pipelines get them too.

`--config auto` and `--config p/...` download rules from `semgrep.dev`. Those rules have their own license, so check it before using them.

Do not use `install.sh` or `install.ps1` from the repository. They download from a public release page that does not exist yet.

Updates, rollback, problems and what was tested are in the full deployment guide. Ask Ashutosh for it.
