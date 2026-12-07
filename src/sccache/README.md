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

None beyond a Debian or Ubuntu base image with `curl`, `tar` and `sha256sum`, on `amd64` or `arm64`.
sccache's release is a single static binary.

```json
"features": {
    "ghcr.io/orianna-ai/devcontainer-features/sccache:1": {}
}
```

## Why not the distribution's package

Ubuntu 26.04 packages sccache 0.13.0. `build-cache setup sccache` writes a config that needs sccache
0.19.0 or later, and an older sccache refuses that config, which fails every Cargo build that
compiles through it. The upstream release is also built with every storage backend, including the
WebDAV one build-cache serves.

## Where it installs

The binary is extracted from the release's `sccache-v<version>-<arch>-unknown-linux-musl.tar.gz`,
after the tarball is checked against the `.sha256` file the release publishes beside it, to
`/usr/local/share/sccache/bin/sccache` and symlinked to `/usr/local/bin/sccache`: one root-owned
copy, readable and executable by every user, writable by none of them.

## Version pinning

`version` accepts an exact `X.Y.Z` release tag, which freezes sccache into the image digest. The
default, `latest`, resolves GitHub's newest release at *image build* time, so it is still fixed for
the life of the image and moves only when the image is rebuilt.

## Configuration

Nothing is configured at build time, and no compiler is wrapped. Set `RUSTC_WRAPPER=sccache` to
compile Cargo builds through it, or run `eval "$(build-cache setup sccache)"`, which does that and
points sccache's cache at build-cache.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
