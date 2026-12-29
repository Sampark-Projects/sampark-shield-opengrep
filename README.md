<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
  <img src="images/logo.svg" width="72" alt="">
</picture>

# Sampark Shield

**A shield for your source code.**

Sampark Shield reads your source code and reports bugs and security problems. Rules look like the code they match, so you
can write your own in minutes. It runs on your machine, and your code stays there.

![Terminal with a scan that found an unsafe shell command and a weak password hash](images/scan.png)

## Install

Linux and macOS:

```bash
curl -fsSL https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.sh | bash
```

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.ps1 | iex
```

Other ways to install, and how to build from source, are in [INSTALL.md](INSTALL.md).

## First scan

```bash
cd your-project
sampark-shield scan --config auto
```

`--config auto` downloads rules that fit your project and sends the project URL to the rule registry. To use only your own
rules, pass a file or folder instead: `--config rules/`.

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
- Bugs: https://github.com/TODO_GITHUB_ORG/sampark-shield/issues
- Security problems: see [SECURITY.md](SECURITY.md)

## License

Released under the GNU Lesser General Public License, version 2.1. See [LICENSE](LICENSE) and [COPYRIGHT](COPYRIGHT).
Sampark Shield is based on open-source projects, which are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

A product by Sampark Softwares Pvt Ltd. [Open-source licenses](THIRD_PARTY_NOTICES.md)
