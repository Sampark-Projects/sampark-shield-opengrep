# Install Sampark Shield

## Docker Compose

This is the recommended way. Follow [deploy/README.md](deploy/README.md).

There is no public release yet, so `install.sh`, `install.ps1` and the releases page cannot be used.

## Build from source

You need OCaml 5.5.1 with `dune` and `opam`, a C compiler, `make`, `git`, and the PCRE2 (10.43 or later), GMP and libev
libraries. On Windows, build in WSL.

```sh
git clone --branch release/qa https://github.com/Sampark-Projects/sampark-shield-opengrep.git
cd sampark-shield-opengrep
sh deploy/prepare-source.sh
make setup
make core
./bin/sampark-shield --help
```

`prepare-source.sh` downloads the source libraries that the build needs. `make setup` installs the dependencies
and takes a while. You need it again only when they change.

To run the tests, use `sh deploy/prepare-source.sh --with-tests` and then `make core-test`. The
[Makefile](Makefile) describes the other targets.
