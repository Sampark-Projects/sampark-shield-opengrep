# Ignore code

## Ignore one finding

Add a `nosamparkshield` comment at the end of the line, or alone on the line above:

```python
digest = hashlib.md5(data)  # nosamparkshield

# nosamparkshield
digest = hashlib.md5(data)
```

It is better to name the rule. Other rules then still apply to that line:

```python
digest = hashlib.md5(data)  # nosamparkshield: python.weak-hash
```

Separate several rule ids with commas. Upper and lower case do not matter.

- `--disable-nosem` ignores these comments and reports everything.
- `--sampark-shield-ignore-pattern=noscan` accepts `noscan` as an additional comment.

## Ignore files

Create a file named `.samparkshieldignore`. It uses the same syntax as `.gitignore`:

```gitignore
# Generated code
src/gen/
*.pb.go

# Scan this one anyway
!src/gen/handwritten.py
```

You can place such a file in any folder. It applies to that folder and everything below it.

Without a `.samparkshieldignore` file in the root of your project, a built-in list is used. It skips version control
folders, installed packages (`node_modules/`, `.venv/`), build output (`build/`, `dist/`, `vendor/`, `*.min.js`) and tests
(`test/`, `tests/`, `testsuite/`, `*_test.go`). Your own file in the root replaces this list, so add the entries that you
still want.

`--samparkshieldignore-filename=FILE` reads another file name instead.

To see which files are skipped, and why, run a scan with `--verbose`.
