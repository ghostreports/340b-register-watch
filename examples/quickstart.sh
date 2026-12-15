#!/usr/bin/env bash
# Free REST calls to the 340B Register Watch by Ghost Reports API with curl.
set -euo pipefail

curl -sS "https://340b.ghostreports.com/api/v1/search?q=walgreens"
echo
