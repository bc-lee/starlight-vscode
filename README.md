# Starlight

Starlight is a lightweight Visual Studio Code extension for Starlark syntax highlighting in Bazel files.

## Features

- TextMate-based Starlark syntax highlighting
- Line comments using `#`
- Bracket and quote pairing

## Supported Files

- `BUILD`
- `WORKSPACE`
- `WORKSPACE.bzlmod`
- `MODULE.bazel`
- `REPO.bazel`
- `*.bzl`
- `*.bazel`

## Non-goals

This extension does not run Bazel, index workspaces, provide CodeLens, start a language server, format files, or run Buildifier.

## Development

```bash
pnpm install
pnpm test
pnpm package
```

This project pins pnpm in `package.json` and configures `minimumReleaseAge: 10080` in `pnpm-workspace.yaml`.

## License / Attribution

See LICENSE and NOTICE.
