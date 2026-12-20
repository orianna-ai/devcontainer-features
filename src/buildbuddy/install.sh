#!/bin/bash
set -euo pipefail

VERSION="${VERSION:-latest}"
INSTALL_PATH="/usr/local/share/buildbuddy"
RELEASES_URL="https://github.com/buildbuddy-io/bazel/releases"

for tool in curl sha256sum; do
	if ! command -v "${tool}" >/dev/null 2>&1; then
		echo "${tool} was not found; it is needed to install the BuildBuddy CLI" >&2
		exit 1
	fi
done

case "$(uname -m)" in
x86_64 | amd64) arch=x86_64 ;;
aarch64 | arm64) arch=arm64 ;;
*)
	echo "BuildBuddy publishes no linux CLI build for $(uname -m)" >&2
	exit 1
	;;
esac

if [ "${VERSION}" = "latest" ]; then
	latest_url="$(curl -fsSL -o /dev/null -w '%{url_effective}' "${RELEASES_URL}/latest")"
	VERSION="${latest_url##*/}"
fi

if [[ ! ${VERSION} =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
	echo "version must be X.Y.Z or latest, not ${VERSION}" >&2
	exit 1
fi

binary="bazel-${VERSION}-linux-${arch}"

staging="$(mktemp -d)"
trap 'rm -rf "${staging}"' EXIT

curl -fsSL "${RELEASES_URL}/download/${VERSION}/${binary}" -o "${staging}/${binary}"
curl -fsSL "${RELEASES_URL}/download/${VERSION}/${binary}.sha256" -o "${staging}/${binary}.sha256"
(cd "${staging}" && sha256sum -c --status "${binary}.sha256") || {
	echo "${binary} does not match the checksum ${VERSION} publishes" >&2
	exit 1
}

install -D -m 0755 "${staging}/${binary}" "${INSTALL_PATH}/bin/bb"
ln -sfn "${INSTALL_PATH}/bin/bb" /usr/local/bin/bb

chown -R root:root "${INSTALL_PATH}"
chmod -R a+rX,go-w "${INSTALL_PATH}"
