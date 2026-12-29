# Install Sampark Shield

## Install script

Linux and macOS:

```sh
curl -fsSL https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.sh | bash
```

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.ps1 | iex
```

The script puts each version in `~/.sampark-shield/cli/<version>` and links the newest one as `latest`.

| Task                       | `install.sh`          | `install.ps1`       |
| -------------------------- | --------------------- | ------------------- |
| Install one version        | `-v v2.2.0`           | `-Version v2.2.0`   |
| List versions              | `-l`                  | `-List`             |
| Require a valid signature  | `--verify-signatures` | `-VerifySignatures` |

To pass options without cloning the repository:

```sh
curl -fsSL https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.sh | bash -s -- -v v2.2.0
```

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/TODO_GITHUB_ORG/sampark-shield/main/install.ps1))) -Version v2.2.0
```

Signatures are checked with [Cosign](https://github.com/sigstore/cosign) when it is installed.

The script starts the new binary once to test it. Set `SAMPARK_SHIELD_SKIP_BINARY_TEST=1` where that is not possible, for
example when you build a container image for another processor.

## Download a binary

Every release has one file for each platform on the
[releases page](https://github.com/TODO_GITHUB_ORG/sampark-shield/releases). Download it, make it executable and move it to
a folder in your `PATH`. The Windows archive contains `sampark-shield.exe` and the DLLs it needs. Keep them in one folder.

## Build from source

You need OCaml 5.5.1 with `dune` and `opam`, a C compiler, `make`, `git`, and the PCRE2 (10.43 or later), GMP and libev
libraries. On Windows, build in WSL.

```sh
git clone https://github.com/TODO_GITHUB_ORG/sampark-shield
cd sampark-shield
git submodule update --init --recursive
make setup
make core
./bin/sampark-shield --help
```

`make setup` installs the dependencies and takes a while. You need it again only when they change.

Run the tests with `make core-test`. The [Makefile](Makefile) describes the other targets.
