# reaper-DDP-Marker-Editor
A Reaper plugin extension that edits DDP markers in a listbox.

## macOS on Apple Silicon

This branch builds a universal `reaper_ddpedit.dylib` (arm64 + x86_64) with a current WDL (the 2018 copy does not compile for arm64). Run `./build_mac.sh` (Xcode command line tools only), then copy `build/reaper_ddpedit.dylib` into `~/Library/Application Support/REAPER/UserPlugins/` with REAPER closed, and restart REAPER. Remove any older `reaper_ddpedit_64.dylib` from that folder, otherwise the action is registered twice. The editor is the action "DDP marker editor".

Original code by Sergej Maršnjak. Many thanks for sharing, and making this possible.

Special thanks to Justin Frankel for fixing bugs, and porting to Mac.

Thanks to Christian Fillion for helping add column drag and drop, ini fixes, and code help.

Thanks to SWS for code snippets, Tim Payne, SNM, and Xenakios.
