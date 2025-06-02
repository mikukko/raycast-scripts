#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Open URL in Chrome
# @raycast.mode silent
# @raycast.packageName Browser

# Optional parameters:
# @raycast.icon https://raw.githubusercontent.com/mikukko/iconset/master/chrome.png
# @raycast.argument1 { "type": "text", "placeholder": "URL" }
# @raycast.author Mikukko
# @raycast.authorURL https://raycast.com/Mikukko


URL="$1"
# 简单检查一下是否包含协议头，如果没有就加上 http://
if [[ ! "$URL" =~ ^https?:// ]]; then
  URL="http://$URL"
fi

open -a "Google Chrome" "$URL"