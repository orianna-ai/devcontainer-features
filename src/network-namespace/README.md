
# network-namespace (network-namespace)

Installs network-namespace, rootless network namespaces with dynamic routes, and lets the container's users create them.

## Example Usage

```json
"features": {
    "ghcr.io/orianna-ai/devcontainer-features/network-namespace:1": {}
}
```

## Options

| Options Id | Description | Type | Default Value |
|-----|-----|-----|-----|
| version | Version of network-namespace to install, as X.Y.Z, or latest for the newest release. | string | latest |

## Requirements

A Debian or Ubuntu base image with `curl`, `tar` and `sha256sum`, on `amd64` or `arm64`, and a
host with `/dev/net/tun`. network-namespace is a single static binary.

```json
"features": {
    "ghcr.io/orianna-ai/devcontainer-features/network-namespace:1": {}
}
```

## What it changes about the container

Creating a namespace needs two things a default container doesn't allow, so the feature sets both:

- `/dev/net/tun` is bind-mounted from the host, for the namespace's network device.
- `seccomp=unconfined` and `apparmor=unconfined`, so a user without root can create the user and
  network namespaces. Docker's default seccomp profile refuses that.

On a host that restricts unprivileged user namespaces with AppArmor, as Ubuntu does from 23.10,
the host needs `sysctl -w kernel.apparmor_restrict_unprivileged_userns=0` too: a container can't
change that itself.

Both weaken how well the container is isolated from its host, so think twice before adding the
feature to a container that runs code you don't trust.

## Where it installs

The binary is extracted from the release's `network-namespace-linux-<arch>.tar.gz`, after the
tarball is checked against the release's `checksums.txt`, to
`/usr/local/share/network-namespace/bin/network-namespace` and symlinked to
`/usr/local/bin/network-namespace`: one root-owned copy, readable and executable by every user,
writable by none of them.

## Version pinning

`version` accepts an exact `X.Y.Z` release tag, which freezes network-namespace into the image
digest. The default, `latest`, resolves GitHub's newest release at *image build* time, so it is
still fixed for the life of the image and moves only when the image is rebuilt.


---

_Note: This file was auto-generated from the [devcontainer-feature.json](devcontainer-feature.json).  Add additional notes to a `NOTES.md`._
