## Requirements

None beyond a Debian or Ubuntu base image with `curl`, `tar` and `sha256sum`, on `amd64` or `arm64`.
build-cache is a single static binary.

```json
"features": {
    "ghcr.io/orianna-ai/devcontainer-features/build-cache:1": {}
}
```

## Where it installs

The binary is extracted from the release's `build-cache-linux-<arch>.tar.gz`, after the tarball is
checked against the release's `checksums.txt`, to `/usr/local/share/build-cache/bin/build-cache`
and symlinked to `/usr/local/bin/build-cache`: one root-owned copy, readable and executable by every
user, writable by none of them.

## Version pinning

`version` accepts an exact `X.Y.Z` release tag, which freezes build-cache into the image digest. The
default, `latest`, resolves GitHub's newest release at *image build* time, so it is still fixed for
the life of the image and moves only when the image is rebuilt.

## Credentials

Nothing is configured at build time. `build-cache serve` takes its store's credentials at run time,
and `build-cache setup` points build tools at the server it starts on `127.0.0.1:12321`.
