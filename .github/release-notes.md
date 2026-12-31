**PS5 beta 0.2.0 • Codename Engine 1.1.0**

This is an unofficial, AI-assisted engine port. The Codename team, the Funkin' Crew and Sony do not support it. This build needs testing on a real console.

### Installation and upgrades

1. Back up your saves and mods in `/data/codename-ps5/` before upgrading.
2. Install `PPSA52210.zip` with your PS5 homebrew app installer.
3. Copy your own unpacked Codename Engine 1.1.0 **assets** folder to `/data/codename-ps5/assets/`. Check that `/data/codename-ps5/assets/fonts/vcr.ttf` exists. Keep the original folder names and capitalization. Restart the app after copying.

This package contains the engine and PS5 interface files only. The original game data, artwork and soundtrack are excluded. Your assets stay in the data folder across app updates.

### Changes

- Updated to [Codename Engine v1.1.0](https://github.com/CodenameCrew/CodenameEngine/releases/tag/v1.1.0) with updated Haxe libraries and PS5 build patches.
- Updated DualSense detection and controller registration for SDL3’s new driver interface.
- Startup skips inaccessible mod and addon folders and ignores invalid autoload entries. The desktop updater no longer checks for backup files on the console.
- The port keeps its existing save ID. Editor temporary files and crash dumps use writable paths.
- Logs identify the build. Missing base files trigger a setup message before the title screen.

Psych and V-Slice mods, video cutscenes and Discord remain disabled. For a startup failure, please attach `codename.log` and any new `crash.txt` or `error.txt` from `/data/codename-ps5/logs/` to a [bug report](https://github.com/Richie133/Friday-Night-Funkin-Codename-Ps5-port/issues). The symbols archive is only needed for debugging.
