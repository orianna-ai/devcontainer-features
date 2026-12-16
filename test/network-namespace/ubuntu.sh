#!/bin/bash
set -e

# shellcheck source=/dev/null
source \
	dev-container-features-test-lib

INSTALL_PATH=/usr/local/share/network-namespace

resolves_inside_the_shared_prefix() {
	resolved="$(readlink -f "$(command -v network-namespace)")" || return 1
	test -x "${resolved}" || return 1
	case "${resolved}" in
	"${INSTALL_PATH}"/*) return 0 ;;
	*) return 1 ;;
	esac
}

not_writable_by_remote_user() {
	! test -w /usr/local/bin/network-namespace &&
		! test -w "${INSTALL_PATH}/bin/network-namespace"
}

runs_a_command_in_a_namespace() {
	network-namespace create feature-test >/dev/null &&
		network-namespace exec feature-test -- printenv NETWORK_NAMESPACE |
		grep -qxF feature-test
	status=$?
	network-namespace delete feature-test >/dev/null 2>&1 || true
	return "${status}"
}

check 'check if network-namespace exists' bash -c "command -v network-namespace"
check 'check if network-namespace runs' bash -c "network-namespace --version"
check 'check if network-namespace resolves inside the shared prefix' resolves_inside_the_shared_prefix
check 'check if the shared install is read-only to the remote user' not_writable_by_remote_user
check 'check if the remote user can run a command in a namespace' runs_a_command_in_a_namespace
reportResults
