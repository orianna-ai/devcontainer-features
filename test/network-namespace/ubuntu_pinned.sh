#!/bin/bash
set -e

# shellcheck source=/dev/null
source \
	dev-container-features-test-lib

PINNED_VERSION=0.1.0

installs_the_pinned_version() {
	network-namespace --version | grep -qxF "network-namespace version ${PINNED_VERSION}"
}

check 'check if network-namespace exists' bash -c "command -v network-namespace"
check 'check if network-namespace installed the pinned version' installs_the_pinned_version
reportResults
