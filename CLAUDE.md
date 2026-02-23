# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Homebrew tap repository for `t-chov`'s custom formulae. It hosts pre-built binary installations sourced from GitHub Releases.

## Commands

```bash
# Audit a formula for style and correctness
brew audit --strict Formula/<name>.rb

# Install a formula locally for testing
brew install --build-from-source Formula/<name>.rb

# Run formula tests
brew test Formula/<name>.rb

# Lint a formula
brew style Formula/<name>.rb
```

## Formula Structure

Each formula in `Formula/` follows this pattern:

- Uses `on_macos`/`on_linux` blocks with `Hardware::CPU.arm?` checks to serve platform-specific pre-built binaries from GitHub Releases
- `install` block installs the binary into `bin`
- `test` block verifies the binary runs and outputs the expected version string

## Adding or Updating a Formula

When bumping a version:
1. Update `version` field
2. Update all four `url` strings (darwin arm64/amd64, linux arm64/amd64) to the new release tag
3. Recompute `sha256` for each archive: `curl -sL <url> | shasum -a 256`
