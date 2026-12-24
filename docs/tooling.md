<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Python and Markdown tooling

Setup, version pinning, and lint configuration for the repository's Markdown and Python tools.

## Markdown

**Prettier formats, markdownlint checks, matching the sibling repos.** Both are pinned in
`package.json` / `package-lock.json` and run from `node_modules` (`make md-tools` runs `npm ci`);
never use a global `prettier` or `markdownlint`. After every Markdown edit, from the repository
root:

```sh
make format-md   # Prettier rewrites, then markdownlint --fix
make lint-md     # Both check; make lint includes it
```

Prettier owns layout: prose wrapped at 100 columns (`proseWrap: "always"`), tables aligned, and list
markers consistent. Do not wrap or align by hand, and do not add another Markdown formatter.
`.prettierignore` limits Prettier to `*.md`, so `.scad`, Python, and JSON stay with their own tools.
`.markdownlint.jsonc` extends `markdownlint/style/prettier`, turning off the layout rules a
formatter owns so the command line, the editor, and Prettier agree. `.gitignore` excludes
`.pytest_cache/` and `.ruff_cache/`, which keeps both tools from scanning cached Markdown files.

**Everything else stays on, and the fix is the document rather than the rule.** Do not reach for
`<!-- markdownlint-disable -->` to quiet a finding. A heading that skipped a level is a structure
problem, and a fence with no language is one GitHub cannot highlight; fix both in the source. Code
blocks here are fenced, and the config enforces that style (`MD046`), so an indented block is a
finding rather than a silent baseline. `markdownlint --fix` handles only a mechanical subset, so
treat what remains as a review list.

## Python environment and Make targets

The tooling lives in a venv, and `make` is how it is reached. `make install` builds `.venv` from
Python 3.14 (probing Homebrew and MacPorts `python@3.14`, `/usr/bin/python3.14`, and on Linux a
`/usr/bin/python3` at 3.14 or newer) and installs `requirements-dev.txt`. It is safe to re-run, and
re-running it is how a change to that file reaches the venv; `make reset-venv` starts over. The VS
Code task _Set Up venv and Install Requirements_ does the same thing for a fresh clone.

`make bootstrap` first installs missing system packages (`make system-deps`). Declare requirements
in `scripts/install-deps.sh`; keep `scripts/lib/install-deps.sh` identical to the sibling repos'
copies.

`test`, `lint`, and `typecheck` all depend on `install`, so a fresh clone can run any of them first
and get the venv built rather than `No such file or directory`. Once the venv holds what
`requirements-dev.txt` names, that dependency costs a pip call and nothing else.

```sh
make install    # Builds .venv and installs requirements-dev.txt
make test       # .venv/bin/python -m unittest discover -s tests
make lint       # lint-md, ruff check ., and ruff format --check .
make typecheck  # pyright, against the [tool.pyright] bar
```

## Version pinning, Ruff, and Pyright

**The venv is where the versions are pinned.** `ruff` and `pyright` come from `requirements-dev.txt`
rather than from Homebrew, pinned with `==` rather than `>=`, so the version a finding comes from is
the one this repository names. A floor is not a pin: two machines installing a month apart resolve a
floor to different versions, introducing the same drift that the named rule set in `pyproject.toml`
exists to keep out. Raise a version deliberately and `make install` carries it in. The scripts
themselves need neither package, but everything Python goes through `.venv` anyway (the build tasks,
tests, lint, and editor), so the interpreter that builds a model is the one that analyses the code
building it. Nothing needs activating: every entry point names the interpreter by path, and neither
script carries a shebang or an executable bit.

`ruff format` is the Python counterpart of `scadformat` and Prettier: run it on every `.py` file you
touch, and let it own the wrapping rather than setting a column by eye.

**Ruff reads Markdown as well**, which is why `ruff format --check .` counts more files than there
are `.py` files here. It would format a Python code fence if a document ever grew one. A repository
that hits trouble with that can exclude the offender (for example, `linux-scripts` excludes its
`AGENTS.md`).

**The rule set is pinned rather than inherited.** `[tool.ruff.lint] select` names every family that
runs, because Ruff's default set changes between releases and an upgrade quietly widening it would
leave unrelated findings in the repository.

**`target-version` is the floor, not the interpreter in front of you.** The test modules put their
context managers in parentheses, which is specified in Python 3.10. It is pinned there so
`pyupgrade` never rewrites the code to syntax an older `python3` could not run. `[tool.pyright]`
carries the same version floor.

**Every ignore carries its reason:**

- `RUF001` to `RUF003` are off because the reports and prose use Unicode punctuation and symbols (en
  dashes, degree signs, and multiplication signs) on purpose; `pyproject.toml` records the full
  rationale.
- `PERF203` and `PERF401` are off because both findings land in `build.py`'s bookkeeping over a
  small file list, where the rule's advice costs more than it buys: the rollback loop must attempt
  every artifact even when one fails, and the staging loop appends incrementally so `finally` can
  clean up after a half-staged build.
- `E402` is off for `tests/*.py` alone, because those modules put `scripts/` on `sys.path` before
  importing what they test.

**Pylance's bar lives in `pyproject.toml`, not in `.vscode/settings.json`.** A pyright config file
wins over any `python.analysis.*` setting, so it is the one place the editor and a pyright CLI both
read. `.vscode/settings.json` keeps only what has no pyright equivalent: which interpreter to start
from, which environment manager to use, and the test runner command
`.venv/bin/python -m unittest discover -s tests`.

**`extraPaths` is what resolves the test imports.** The test modules import `build` and `overhangs`
by bare name after putting `scripts/` on `sys.path` at run time. Pyright does not run that call, so
without `extraPaths = ["scripts"]` it reports both imports as unresolved. Setting it in
`pyproject.toml` keeps the CLI and editor aligned.
