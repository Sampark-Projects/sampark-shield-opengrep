# Write rules

A rule is a piece of YAML that describes code you want to find.

```yaml
rules:
  - id: python.unsafe-shell
    languages: [python]
    severity: ERROR
    message: User input reaches a shell command. Pass a list of arguments and leave out shell=True.
    pattern: subprocess.run(..., shell=True, ...)
```

Save it as `rules/unsafe-shell.yaml` and run `sampark-shield scan --config rules/`.

| Key         | Meaning                                               |
| ----------- | ----------------------------------------------------- |
| `id`        | A unique name                                         |
| `languages` | The languages to scan, or `generic` for other files   |
| `severity`  | `INFO`, `WARNING` or `ERROR`                          |
| `message`   | What is wrong and what to do                          |
| `fix`       | Optional. The replacement that `--autofix` writes     |
| `metadata`  | Optional. Any extra data, copied to the JSON report   |

## Patterns

Patterns are code in the language you scan, with two additions:

- `...` stands for any arguments, statements or characters.
- `$NAME` matches any one piece of code and remembers it. Used twice, it must match the same code both times.

```text
$X == $X            a comparison with itself
open(...)           any call of open
"..."               any string
if ($C) { ... }     any if statement
```

Try a pattern without a rule file:

```bash
sampark-shield scan -l python -e '$X == $X' src/
```

## Combine patterns

```yaml
patterns:
  - pattern: hashlib.md5(...)
  - pattern-not-inside: |
      def checksum(...):
        ...
```

| Key                             | Meaning                                    |
| ------------------------------- | ------------------------------------------ |
| `patterns`                      | All of them must match                     |
| `pattern-either`                | At least one must match                    |
| `pattern-not`                   | Remove these matches                       |
| `pattern-inside`                | Keep only matches inside this code         |
| `pattern-not-inside`            | Remove matches inside this code            |
| `pattern-regex`                 | Match text with a regular expression       |
| `metavariable-regex`            | Check a `$NAME` with a regular expression  |
| `metavariable-pattern`          | Check a `$NAME` with more patterns         |
| `metavariable-comparison`       | Compare a `$NAME` with a number            |
| `focus-metavariable`            | Report only the code of this `$NAME`       |

## Follow data with taint rules

```yaml
rules:
  - id: python.command-injection
    languages: [python]
    severity: ERROR
    message: Request data reaches a shell command.
    mode: taint
    pattern-sources:
      - pattern: flask.request.$ANY
    pattern-sanitizers:
      - pattern: shlex.quote(...)
    pattern-sinks:
      - pattern: os.system(...)
```

A finding is reported when data from a source reaches a sink without passing a sanitizer. To follow data across files, add
`interfile: true` under `options` and scan with `--enable-interfile`.

## Test rules

Put example code next to the rule, with the same name and a different extension. Mark the lines with comments:

```python
# ruleid: python.unsafe-shell
subprocess.run(cmd, shell=True)

# ok: python.unsafe-shell
subprocess.run(["ls", path])
```

```bash
sampark-shield test rules/
sampark-shield validate rules/
```

`test` checks that the marked lines are reported, and only those. `validate` finds mistakes in the rule
files. It downloads extra checks from the public rule registry, so it needs a connection.

## Understand a match

- `--matching-explanations` with `--json` shows how each part of a rule matched.
- `sampark-shield show dump-ast python file.py` prints the syntax tree of a file.
