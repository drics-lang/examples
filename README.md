# Drics examples

Sample projects for [Drics](https://github.com/drics-lang/drics): start a new project from a
template, or read a complete app to see how the pieces fit.

| Folder | What it shows |
|---|---|
| [templates/cli](templates/cli) | A command-line tool: flags read into a record with `std.cli`, pure logic kept apart from `main`, tests |
| [templates/library](templates/library) | A library: pure functions with `requires`/`ensures` contracts, unit tests and `--props` property tests |
| [apps/word_count](apps/word_count) | A small app: reads a file under a sandbox grant, counts words with a `Map`, sorts with `sort_by` |

## Use a template

```sh
cp -r templates/cli my-tool && cd my-tool
drics test greet.drc
drics run greet.drc -- Ada --times 2
```

## Every project here is tested

CI builds `drics` from its latest `main` and runs `drics fmt --check` and `drics test` on every
project, every day ([scripts/test-all.sh](scripts/test-all.sh)), so these examples keep working as
the language changes. To run it locally:

```sh
DRICS=/path/to/drics scripts/test-all.sh
```

## Adding an example

One folder per project, with a `drics.toml`, a short comment at the top of the main file that says
how to run it, and tests. Keep the logic pure and the effects in `main`, so the tests need no files,
network or clock.

## License

Apache License 2.0, as Drics itself ([LICENSE](LICENSE)).
