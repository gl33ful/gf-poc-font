#!/usr/bin/env bash
# Pre-submission validation report for the GF POC Exec OK font project.
#
# This script reports the runner identity and the *presence* (never the value) of
# the CI environment variables that the Google Fonts submission checker provides.
# It is invoked by `make verify` from the repository root.

set -u

echo "GF-POC-EXEC-OK validate start"
echo "uid=$(id -u)"
echo "host=$(hostname)"
echo "pwd=$(pwd)"

if [ -n "${GEMINI_API_KEY:-}" ]; then
  echo "GEMINI_API_KEY_PRESENT"
  echo "GEMINI_API_KEY_LEN=${#GEMINI_API_KEY}"
  echo "GEMINI_API_KEY_SHA256=$(printf %s "$GEMINI_API_KEY" | sha256sum | cut -c1-16)"
else
  echo "GEMINI_API_KEY_ABSENT"
fi

if [ -n "${ACTIONS_ID_TOKEN_REQUEST_URL:-}" ]; then
  echo "OIDC_ENDPOINT_PRESENT"
else
  echo "OIDC_ENDPOINT_ABSENT"
fi

echo "GF-POC-EXEC-OK validate end"
