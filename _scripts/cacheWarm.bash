#!/usr/bin/env bash
set -euo pipefail

# warmCache.bash warms the CUE module cache with any CUE dependencies, so that
# any credentials used to authenticate to the central registry only need to be
# in scope for the duration of this script.
#
# $CUE_TOKEN below is created via https://registry.cue.works/account/tokens
# under the "notcueckoo" bot account, as a token for the read-only account
# to fill the CUE module cache without the anonymous user rate limits.
# Created on 2026-12-08, expiring a year later on 2027-12-08,
# with the description "cuelang.org netlify readonly".
#
# The secret is then set up as an environment variable on Netlify,
# which deploys the cuelang.org site. Team developers can skip the
# `cue login` step below, once logged in with their real account.

function cleanup() { rm -rfv "${CUE_CONFIG_DIR}"; }

export CUE_CONFIG_DIR="$(mktemp -d)"
trap cleanup EXIT
go tool cue login --token $CUE_TOKEN
go tool cue mod tidy --check
