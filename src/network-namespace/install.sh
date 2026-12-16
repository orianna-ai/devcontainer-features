#!/bin/bash
set -euo pipefail

VERSION="${VERSION:-latest}"
INSTALL_PATH="/usr/local/share/network-namespace"
RELEASES_URL="https://github.com/orianna-ai/network-namespace/releases"

for tool in curl sha256sum; do
	if ! command -v "${tool}" >/dev/null 2>&1; then
		echo "${tool} was not found; it is needed to install network-namespace" >&2
		exit 1
	fi
done

case "$(uname -m)" in
x86_64 | amd64) arch=amd64 ;;
aarch64 | arm64) arch=arm64 ;;
*)
	echo "network-namespace publishes no linux build for $(uname -m)" >&2
	exit 1
	;;
esac

if [ "${VERSION}" = "latest" ]; then
	latest_url="$(curl -fsSL -o /dev/null -w '%{url_effective}' "${RELEASES_URL}/latest")"
	VERSION="${latest_url##*/v}"
fi

if [[ ! ${VERSION} =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
	echo "version must be X.Y.Z or latest, not ${VERSION}" >&2
	exit 1
fi

archive="network-namespace-linux-${arch}.tar.gz"

staging="$(mktemp -d)"
trap 'rm -rf "${staging}"' EXIT

curl -fsSL "${RELEASES_URL}/download/v${VERSION}/${archive}" -o "${staging}/${archive}"
curl -fsSL "${RELEASES_URL}/download/v${VERSION}/checksums.txt" -o "${staging}/checksums.txt"
(cd "${staging}" && grep -E "  ${archive}\$" checksums.txt | sha256sum -c --status -) || {
	echo "${archive} does not match the checksum v${VERSION} publishes" >&2
	exit 1
}

tar -xzf "${staging}/${archive}" -C "${staging}" network-namespace

install -D -m 0755 "${staging}/network-namespace" "${INSTALL_PATH}/bin/network-namespace"
ln -sfn "${INSTALL_PATH}/bin/network-namespace" /usr/local/bin/network-namespace

chown -R root:root "${INSTALL_PATH}"
chmod -R a+rX,go-w "${INSTALL_PATH}"
