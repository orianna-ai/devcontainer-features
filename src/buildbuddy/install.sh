#!/bin/bash
set -euo pipefail

curl -fsSL https://install.buildbuddy.io | bash # nosemgrep: bash.curl.security.curl-pipe-bash.curl-pipe-bash
