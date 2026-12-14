# Contributing

Contributions are welcome.
Please open a Pull Request against the `main` branch.

## Getting started

This project uses [`uv`](https://docs.astral.sh/uv/). 
Install the project and its development dependencies with

```sh
uv sync
```

A [`justfile`](justfile) provides the common tasks, most of them imported from [`template.just`](template.just).
Run every check and build the docs with `uv run just`, and list the other recipes, each with a one-line description, with `uv run just --list`.

The recipes call tools installed in the project's virtual environment, so prefix each command with `uv run`, e.g. `uv run just test`, unless that environment is activated (for example by direnv).

Consider installing [`pre-commit`](https://pre-commit.com/) so that the hooks in [`.pre-commit-config.yaml`](.pre-commit-config.yaml) run before each commit:

```sh
uv tool install pre-commit
pre-commit install
```

## Pull requests

Fill in the `## Changelog` section of the description: one line saying what changes for users, in one or two sentences and without links, or `none`.
Start it `Breaking: ` if users must act, and give the steps in the description, which the line will link to.
CI checks the format, and fails a pull request that edits `CHANGELOG.md`: the maintainer collects the lines into it at release.
Below it, the `## AI use` section says which parts were written or reviewed by AI, and which tools were used, or `none`; CI checks only that it is there.

## Documentation

The documentation is built with [Zensical](https://zensical.org/) from the Markdown in `docs/`, plus an API reference generated from docstrings by [mkdocstrings](https://mkdocstrings.github.io/).

A `python exec="on"` block in `docs/` runs during the build, through [markdown-exec](https://pawamoy.github.io/markdown-exec/), and its output goes into the page.
The build passes even when a block raises, so `tests/test_docs.py` runs every such block.

Preview the site locally with `just docs-serve`.

## Releasing

Every PR merges to `main`; a release is a tag on it, made by the maintainer only.

1. `uv version --bump rc` (`0.2.0.dev1` → `0.2.0rc1`, `0.2.0rc1` → `0.2.0rc2`), or `--bump stable` for a full release, then `just changelog`, and commit them to `main`.
   `just changelog` adds the `## Changelog` line of every merged pull request not yet in `CHANGELOG.md`, under the version without its pre-release suffix, so `0.2.0rc1` and `0.2.0` share one section, `## 0.2.0`.
2. `just release`, which refuses a dev version, a dirty tree, a `main` that differs from `origin/main`, or runtime dependencies or extras the release cannot name (`just check-release-deps`): any git, url or path source, since the wheel omits `[tool.uv.sources]`, and for a stable version a pre-release specifier.
   It also refuses a version without its section in a committed `CHANGELOG.md`, and creates the GitHub release with that section as its notes.
3. After a full release, `uv version --bump minor --bump dev` and commit, so a git install of `main` does not report the released version.
   After a pre-release, `main` keeps reporting the rc version until the next bump; that is accepted.

A pre-release lets downstream projects test unreleased work from PyPI, by asking for it explicitly (`>=0.2.0rc1`), while everyone else keeps the last stable release.

The docs site deploys only on a stable release, so it documents what PyPI serves.
To rebuild a release's docs: `gh workflow run docs.yml -f ref=v0.2.0`.
Running it without `ref` deploys `main`, so the site then documents unreleased work; to publish a docs fix properly, release a patch.

TestPyPI is manual only (Actions → "Publish to PyPI" → testpypi), as a dry run after changing the publish workflow or the build.

## Style

- Ruff enforces formatting and lint; see `[tool.ruff]` in `pyproject.toml`.
- Public functions and classes in `src/` need docstrings, in [Google style](https://google.github.io/styleguide/pyguide.html#38-comments-and-docstrings).
- Type annotations are expected; `pyright` runs over `src/` and `tests/`.
