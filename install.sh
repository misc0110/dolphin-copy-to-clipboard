#!/bin/bash
if command -v wl-copy >/dev/null 2>&1
then
    /usr/bin/printf "\xE2\x9C\x94 wl-clipboard is installed\n"
elif command -v xclip >/dev/null 2>&1
then
    /usr/bin/printf "\xE2\x9C\x94 xclip is installed\n"
else
    /usr/bin/printf "\xE2\x9C\x94 Script requires either xclip or wl-clipboard!\n"
    exit 1
fi
mkdir -p ~/.local/share/kio/servicemenus
cp copy-file-content.desktop ~/.local/share/kio/servicemenus/
chmod +x ~/.local/share/kio/servicemenus/copy-file-content.desktop
/usr/bin/printf "\xE2\x9C\x94 Plugin installed successfully! Restart Dolphin, then you have a 'Copy file content to clipboard' option in your context menu.\n"
