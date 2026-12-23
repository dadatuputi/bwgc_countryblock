# Notes for coding agents

## Names

Commit subjects and pull request titles follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/):
`type(scope): description`, at most 72 characters. The scope is optional. Mark a breaking change with `!` and a
`BREAKING CHANGE:` footer. Issue titles are plain sentences with no prefix. Nothing older is renamed.

Types: `feat` (new behaviour), `fix` (bug), `perf` (faster), `refactor` (same behaviour, new shape), `docs`, `test`,
`ci`, `build` (packaging and dependencies), `chore` (upkeep), `style` (formatting), `revert`.

A breaking change also needs the `release:major` label on the pull request: the title does not set the version.
