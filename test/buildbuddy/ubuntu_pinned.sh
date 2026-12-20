#!/bin/bash
set -e

# shellcheck source=/dev/null
source \
	dev-container-features-test-lib

PINNED_VERSION=5.0.500

installs_the_pinned_version() {
	bb version | grep -qxF "bb ${PINNED_VERSION}"
}

check 'check if bb exists' bash -c "command -v bb"
check 'check if bb installed the pinned version' installs_the_pinned_version
reportResults
