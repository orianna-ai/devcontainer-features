#!/bin/bash
set -euo pipefail

VERSION="${VERSION:-latest}"
INSTALL_PATH="/usr/local/share/sccache"
RELEASES_URL="https://github.com/mozilla/sccache/releases"

for tool in curl sha256sum; do
	if ! command -v "${tool}" >/dev/null 2>&1; then
		echo "${tool} was not found; it is needed to install sccache" >&2
		exit 1
	fi
done

case "$(uname -m)" in
x86_64 | amd64) arch=x86_64 ;;
aarch64 | arm64) arch=aarch64 ;;
*)
	echo "sccache publishes no linux build for $(uname -m)" >&2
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

archive="sccache-v${VERSION}-${arch}-unknown-linux-musl"
url="${RELEASES_URL}/download/v${VERSION}/${archive}.tar.gz"

staging="$(mktemp -d)"
trap 'rm -rf "${staging}"' EXIT

curl -fsSL "${url}" -o "${staging}/${archive}.tar.gz"
curl -fsSL "${url}.sha256" -o "${staging}/${archive}.tar.gz.sha256"
echo "$(tr -d '[:space:]' <"${staging}/${archive}.tar.gz.sha256")  ${staging}/${archive}.tar.gz" | sha256sum -c --status - || {
	echo "${archive}.tar.gz does not match the checksum v${VERSION} publishes" >&2
	exit 1
}

tar -xzf "${staging}/${archive}.tar.gz" -C "${staging}" "${archive}/sccache"

install -D -m 0755 "${staging}/${archive}/sccache" "${INSTALL_PATH}/bin/sccache"
ln -sfn "${INSTALL_PATH}/bin/sccache" /usr/local/bin/sccache

chown -R root:root "${INSTALL_PATH}"
chmod -R a+rX,go-w "${INSTALL_PATH}"
