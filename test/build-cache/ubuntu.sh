#!/bin/bash
set -e

# shellcheck source=/dev/null
source \
	dev-container-features-test-lib

INSTALL_PATH=/usr/local/share/build-cache

resolves_inside_the_shared_prefix() {
	resolved="$(readlink -f "$(command -v build-cache)")" || return 1
	test -x "${resolved}" || return 1
	case "${resolved}" in
	"${INSTALL_PATH}"/*) return 0 ;;
	*) return 1 ;;
	esac
}

not_writable_by_remote_user() {
	! test -w /usr/local/bin/build-cache &&
		! test -w "${INSTALL_PATH}/bin/build-cache"
}

check 'check if build-cache exists' bash -c "command -v build-cache"
check 'check if build-cache runs' bash -c "build-cache --version"
check 'check if build-cache resolves inside the shared prefix' resolves_inside_the_shared_prefix
check 'check if the shared install is read-only to the remote user' not_writable_by_remote_user
reportResults
