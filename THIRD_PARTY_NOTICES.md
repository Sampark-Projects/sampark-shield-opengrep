# Third-party notices

Sampark Shield is a product of Sampark Softwares Pvt Ltd. It is a modified version of Opengrep 2.2.0, which is itself a fork
of Semgrep 1.100.0. Both are free software under the GNU Lesser General Public License, version 2.1 (LGPL-2.1).

Sampark Shield is not affiliated with, sponsored by or endorsed by the Opengrep project, Semgrep Inc., or any of their
contributors.

| Project  | Copyright                                    | License  | Source code                           |
| -------- | -------------------------------------------- | -------- | ------------------------------------- |
| Opengrep | Copyright (C) 2025-2026 Opengrep authors     | LGPL-2.1 | https://github.com/opengrep/opengrep  |
| Semgrep  | Copyright (C) 2019-2024 Semgrep Inc.         | LGPL-2.1 | https://github.com/semgrep/semgrep    |

The full license is in [LICENSE](LICENSE) and the original copyright notice is in [COPYRIGHT](COPYRIGHT). Files that have
their own copyright header keep it.

## Changes

Sampark Softwares Pvt Ltd changed the name, texts, terminal output, installers and documentation, and added the settings
names that are listed in [CHANGELOG.md](CHANGELOG.md). Each changed source file has a dated note. In generated files, data
files, test fixtures and test snapshots, where a note would change the content, the changes were made on 2026-12-26 and
2026-12-27. The unchanged files are in the original repository at commit 7580313bd. The changes are also released under the LGPL-2.1.

## Your rights

You may change the library parts of Sampark Shield and use the changed version, as the LGPL-2.1 describes. The complete
source code, with build instructions, is at https://github.com/TODO_GITHUB_ORG/sampark-shield.

## Included components

The git submodules listed in `.gitmodules`, such as the tree-sitter grammars, come from their own projects and contain their
own license files. The same is true for the OCaml and C libraries listed in `dune-project`.

"Semgrep" and "Opengrep" are names of the original projects and may be trademarks of their owners. They are used here only to
identify those projects, and in file names, rule syntax and settings that existing projects depend on.
