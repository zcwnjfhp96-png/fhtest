#!/usr/bin/env bash
set -euo pipefail

# 输出当前机器的 CPU 状态和磁盘状态。

echo "== CPU 状态 =="
echo "核心数: $(nproc)"
echo "负载(load average): $(uptime | awk -F'load average:' '{print $2}')"

echo
echo "== 磁盘状态 =="
df -h

exit 0

