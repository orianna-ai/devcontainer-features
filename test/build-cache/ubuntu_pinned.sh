#!/bin/bash
set -e

# shellcheck source=/dev/null
source \
	dev-container-features-test-lib

PINNED_VERSION=0.11.0

installs_the_pinned_version() {
	build-cache --version | grep -qxF "build-cache version ${PINNED_VERSION}"
}

check 'check if build-cache exists' bash -c "command -v build-cache"
check 'check if build-cache installed the pinned version' installs_the_pinned_version
reportResults
