## Requirements

A Debian or Ubuntu base image with `curl`, `tar` and `sha256sum`, on `amd64` or `arm64`.

## Where it installs

The binary comes from sccache's GitHub release, checked against the release's `.sha256`, and goes to
`/usr/local/share/sccache/bin/sccache`, symlinked to `/usr/local/bin/sccache`.
