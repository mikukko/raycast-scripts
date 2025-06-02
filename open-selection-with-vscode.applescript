#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Open Selection with VSCode
# @raycast.mode silent
# @raycast.packageName Finder Utilities

# Optional parameters:
# @raycast.icon https://raw.githubusercontent.com/mikukko/iconset/master/vscode.png
# @raycast.author Mikukko
# @raycast.authorURL https://raycast.com/Mikukko

# 检查 'code' 命令是否存在
set vscodeCommandPath to ""
try
    set vscodeCommandPath to do shell script "which code"
    if vscodeCommandPath is "" then error "VS Code 'code' command path is empty."
on error errMsg
    display dialog "VS Code 'code' command not found in PATH. Please ensure it's installed (Cmd+Shift+P in VS Code > Shell Command: Install 'code' command in PATH)." with icon stop buttons {"OK"} default button "OK"
    return
end try

tell application "Finder"
    set selectedItems to selection
    if (count of selectedItems) is 0 then
        -- 没有选中项 直接退出
        return
    end if
end tell

repeat with anItem in selectedItems
    set anItemPath to POSIX path of (anItem as alias)
    try
        do shell script quoted form of vscodeCommandPath & " " & quoted form of anItemPath
    on error errMsg number errNum
        set itemName to name of (info for (anItem as alias))
        display dialog "Error opening \"" & itemName & "\" with VS Code: " & errMsg & " (Error " & errNum & ")" with icon caution buttons {"OK"} default button "OK"
    end try
end repeat