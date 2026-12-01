# reaper-DDP-Marker-Editor
A Reaper plugin extension that edits DDP markers in a listbox.

## macOS on Apple Silicon

This fork adds a macOS build that runs natively on Apple Silicon (M1 and later) as well as on Intel Macs. The original 2018 Mac build is Intel only, so a native (arm64) REAPER does not load it. The extension code is unchanged; the WDL library has been replaced with the current upstream version, because the 2018 copy does not compile for arm64.

### Install

1. Download `reaper_ddpedit.dylib` from [Releases](../../releases).
2. Quit REAPER and copy it into `~/Library/Application Support/REAPER/UserPlugins/`. Remove any older `reaper_ddpedit_64.dylib` from that folder, otherwise the action is registered twice.
3. The library is signed ad hoc, not notarized. If macOS blocks it, run `xattr -d com.apple.quarantine ~/Library/Application\ Support/REAPER/UserPlugins/reaper_ddpedit.dylib`.
4. Start REAPER and look for the action "DDP marker editor".

Tested with REAPER 7.86 (arm64) on macOS.

### Build

Run `./build_mac.sh` (Xcode command line tools only). It builds `build/reaper_ddpedit.dylib` as a universal binary (arm64 + x86_64) with an ad hoc signature.

## Credits

Original code by Sergej Maršnjak. Many thanks for sharing, and making this possible.

Special thanks to Justin Frankel for fixing bugs, and porting to Mac.

Thanks to Christian Fillion for helping add column drag and drop, ini fixes, and code help.

Thanks to SWS for code snippets, Tim Payne, SNM, and Xenakios.
