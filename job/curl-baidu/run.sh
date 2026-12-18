#!/usr/bin/env bash
curl -fsSL --max-time 10 -o /dev/null -w 'HTTP %{http_code}\n' https://www.baidu.com/
