---
title: Autotouch CLI
homepage: https://www.autotouch.ai
tagline: |
  Command-line interface for the Autotouch AI REST API.
---

To update or switch versions, run `webi autotouch@stable` (or `@v0.2`, `@beta`,
etc).

### Files

These are the files / directories that are created and/or modified with this
install:

```text
~/.config/envman/PATH.env
~/.local/bin/autotouch
```

## Cheat Sheet

> `autotouch` is the official zero-dependency Go CLI for the
> [Autotouch AI REST API](https://www.autotouch.ai/docs/api/quickstart) — verify
> API authentication scopes and query leads or companies from the terminal.

### Verify API authentication

```sh
export AUTOTOUCH_API_KEY="your_api_key"
autotouch auth check
```

### Query leads

```sh
autotouch leads query
```

### Query companies

```sh
autotouch companies query
```

### Print version

```sh
autotouch --version
```
