# Command-line interface

This folder contains the `sampark-shield` command: its subcommands, reports and language server. The folder keeps the internal
name `osemgrep`, because module paths and tests depend on it.

| Folder             | Contents                                                          |
| ------------------ | ----------------------------------------------------------------- |
| `cli/`             | Entry point, dispatch of the subcommands and the help screen      |
| `cli_*/`           | One folder for each subcommand. `*_CLI.ml` parses its options.    |
| `core/`            | Types and options that the subcommands share                      |
| `configuring/`     | Environment variables                                             |
| `networking/`      | Download of rules                                                 |
| `reporting/`       | Report formats and the looks (skins) of the text report           |
| `language_server/` | The LSP server                                                    |

Run the end-to-end tests with `make core-test`. Their fixtures are in `tests/scan`, `tests/targeting`, `tests/configs`,
`tests/test_subcommand` and `tests/ls`.
