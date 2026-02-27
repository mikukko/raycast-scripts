#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Open URL With Chrome
# @raycast.mode silent
# @raycast.packageName Browser

# Optional parameters:
# @raycast.icon https://camo.githubusercontent.com/b1ded997835f13be4afaccfc2cc5941b7c899e6cb00a4d2ff589aa4ecb9eeda1/68747470733a2f2f6564656e742e6769746875622e696f2f537570657254696e7949636f6e732f696d616765732f7376672f6368726f6d652e737667
# @raycast.argument1 { "type": "text", "placeholder": "URL" }
# @raycast.author Mikukko
# @raycast.authorURL https://raycast.com/Mikukko


URL="$1"
# 简单检查一下是否包含协议头，如果没有就加上 http://
if [[ ! "$URL" =~ ^https?:// ]]; then
  URL="http://$URL"
fi

open -a "Google Chrome" "$URL"