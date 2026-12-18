#!/usr/bin/env bash
set -euo pipefail

url='https://www.baidu.com/'
printf '[INFO] GET %s\n[DEBUG] ----- HTML BEGIN -----\n' "$url"
curl -sSL --fail-with-body --max-time 10 \
  --write-out '\n[DEBUG] ----- HTML END -----\n[INFO] HTTP %{http_code} | %{content_type} | %{size_download} bytes\n[INFO] DNS %{time_namelookup}s | TCP connected %{time_connect}s | TLS ready %{time_appconnect}s | first byte %{time_starttransfer}s | total %{time_total}s\n[INFO] curl exit=%{exitcode}\n' \
  "$url"
