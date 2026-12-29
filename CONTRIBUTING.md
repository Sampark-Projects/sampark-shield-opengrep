# Contributing

Thank you for helping to improve Sampark Shield. Please read the [code of conduct](CODE_OF_CONDUCT.md) first.

## Before you start

For anything larger than a small fix, open an issue and describe what you want to change. [INSTALL.md](INSTALL.md) explains
how to build the program, and [AGENTS.md](AGENTS.md) describes the code and its rules.

## Commits

- Keep each commit to one change, and make sure that it builds.
- Rebase your branch on `main`. Do not merge `main` into it. We merge with a merge commit, and only when a fast-forward
  would be possible.
- Mention the number of the issue that a commit closes.
- You may rewrite the history of your own branch until it is merged.

## Tests

Add tests for every new feature and every fix. Run `make core-test` before you ask for a review.

## Pull requests

Describe what you changed, why it is needed, and what reviewers should look at. Small pull requests are reviewed faster.

## License and names

- Contributions are released under the [LGPL-2.1](LICENSE).
- Keep existing copyright notices as they are.
- The product name, links and contact of the program are in `libs/commons/Brand.ml`.
