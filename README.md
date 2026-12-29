<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
  <img src="images/logo.svg" width="72" alt="">
</picture>

# Sampark Shield

**A shield for your source code.**

Sampark Shield reads your source code and reports bugs and security problems. Rules look like the code they match, so you
can write your own in minutes. It runs on your machine, and your code stays there.

![Terminal with a scan that found an unsafe shell command and a weak password hash](images/scan.png)

Shield is a command-line tool. It has no web page and no open port: it scans a folder, prints the findings and stops.

## Deploy with Docker Compose

You need a Linux machine with Git, Docker 24 or newer and Docker Compose v2. Use one with about 16 GB of memory for the
build.

```bash
git clone --branch release/qa https://github.com/Sampark-Projects/sampark-shield-opengrep.git
cd sampark-shield-opengrep
cp deploy/.env.example deploy/.env
nano deploy/.env                                            # set SCAN_DIR to the code you want to scan
docker compose -f deploy/docker-compose.yml build           # the first build takes a long time
sh deploy/check.sh                                          # must end with "All checks passed."
docker compose -f deploy/docker-compose.yml run --rm scan   # scans SCAN_DIR
```

The scan ends with exit code 0 when it finds nothing and 1 when it finds something. The image has three example rules. Set
`RULES_DIR` in `deploy/.env` to use your own.

Settings, pipelines and your own rules are explained in [deploy/README.md](deploy/README.md). To build without Docker, see
[INSTALL.md](INSTALL.md).

## What it can do

- Scan more than 30 languages.
- Follow untrusted data through functions and across files.
- Suggest fixes, and apply them with `--autofix`.
- Report only the findings that a change adds.
- Write text, JSON, SARIF, GitLab and JUnit reports.
- Test your rules with `sampark-shield test`.

Languages: Apex, Bash, C, C++, C#, Clojure, Crystal, Dart, Dockerfile, Elixir, Go, HTML, Java, JavaScript, JSON, Jsonnet,
JSX, Julia, Kotlin, Lisp, Lua, OCaml, PHP, Python, R, Ruby, Rust, Scala, Scheme, Solidity, Swift, Terraform, TSX,
TypeScript, Visual Basic, XML, YAML, and a generic mode for other text files.

## Documentation

- [Run scans](docs/running-scans.md)
- [Write rules](docs/writing-rules.md)
- [Ignore code](docs/ignoring-code.md)
- [Use it in CI](docs/ci.md)
- [Use it in your editor](docs/editors.md)
- [Environment variables](docs/environment-variables.md)

## Help

- Questions: TODO_EMAIL
- Bugs: https://github.com/Sampark-Projects/sampark-shield-opengrep/issues
- Security problems: see [SECURITY.md](SECURITY.md)

## License

Released under the GNU Lesser General Public License, version 2.1. See [LICENSE](LICENSE) and [COPYRIGHT](COPYRIGHT).
Sampark Shield is based on open-source projects, which are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

A product by Sampark Softwares Pvt Ltd. [Open-source licenses](THIRD_PARTY_NOTICES.md)
