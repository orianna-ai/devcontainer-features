# sccache (sccache)

Installs sccache, the compiler cache for Rust, C and C++, from its upstream release.

## Example Usage

```json
"features": {
    "ghcr.io/orianna-ai/devcontainer-features/sccache:1": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | Version of sccache to install, as X.Y.Z, or latest for the newest release. | string | latest |

## Requirements

A Debian or Ubuntu base image with `curl`, `tar` and `sha256sum`, on `amd64` or `arm64`.

## Where it installs

The binary comes from sccache's GitHub release, checked against the release's `.sha256`, and goes to
`/usr/local/share/sccache/bin/sccache`, symlinked to `/usr/local/bin/sccache`.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
