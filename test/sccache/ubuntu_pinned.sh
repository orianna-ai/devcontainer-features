#!/bin/bash
set -e

# shellcheck source=/dev/null
source \
	dev-container-features-test-lib

PINNED_VERSION=0.21.0

installs_the_pinned_version() {
	sccache --version | grep -qxF "sccache ${PINNED_VERSION}"
}

check 'check if sccache exists' bash -c "command -v sccache"
check 'check if sccache installed the pinned version' installs_the_pinned_version
reportResults
