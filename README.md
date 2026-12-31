# Codename Engine for PS5 (unofficial port)

An unofficial port of [Codename Engine](https://github.com/CodenameCrew/CodenameEngine),
the Friday Night Funkin' engine, to jailbroken PlayStation 5 consoles, as a native
homebrew app (`PPSA52210`).

> **This port was made with AI help and is not made, checked or supported by the
> Codename Engine team, the Funkin' Crew or Sony.** Report its bugs here, not to
> Codename Engine. If you enjoy it, support the people who made the game and the engine
> by playing them on PC, where both are free:
> [codename-engine.com](https://codename-engine.com) ·
> [Friday Night Funkin' on itch.io](https://ninja-muffin24.itch.io/funkin).
> The game shows this notice when it starts.

**Beta 0.2.0** uses Codename Engine 1.1.0. This build needs testing on PS5.
The release is engine-only. Supply your own unpacked 1.1.0 assets as described below.
Psych Engine and V-Slice support remains disabled.
Please report problems in
[Issues](https://github.com/Richie133/Friday-Night-Funkin-Codename-Ps5-port/issues)
with `/data/codename-ps5/logs/crash.txt` and `codename.log` (same folder;
`codename.prev.log` is the run before the last start), or a photo
of the notification the game shows when it stops. Addresses are written as
`eboot+0x…`; each release has `PPSA52210-symbols.txt.gz`, the function addresses of
its `eboot.bin`, to turn them into names (the console's own error screen adds
`0x400000` to them).

## What it adds to Codename Engine

- **Controller play.** Notes on the D-pad, either stick, or □ ✕ △ ○ (left, down,
  up, right). OPTIONS pauses. Every connected DualSense works.
- **Touchpad as a mouse.** Slide to move the pointer, click to click, two-finger
  click to right-click. Pointer speed is in the options.
- **Chart editor on the touchpad.** Click the touchpad during a song to open Codename's
  chart editor on that song (can be turned off).
- **USB keyboard and mouse**, as on PC (keyboard controls, editors, typing).
- **Mod browser** (△ on the main menu): GameBanana's
  [Codename mod category](https://gamebanana.com/mods/cats/34764), all of
  [FNF on GameBanana](https://gamebanana.com/games/8694), search, and
  [Game Jolt's FNF games](https://gamejolt.com/games/best/tag-fnf). Codename Engine mods
  install; Psych Engine and V-Slice mods are marked as not supported.
  Each mod has a page with pictures, description and files; ✕ downloads and installs it.
  Downloads run in the background (OPTIONS shows them).
- **Custom on-screen keyboard** for searching mods: ✕ types, ○ deletes, △ space,
  □ shift, L1/R1 move the cursor, OPTIONS searches. The touchpad pointer and a USB
  keyboard work too.
- **Mod menu** (□ on the main menu): every installed mod with its page; ✕ plays it,
  △ opens the browser, □ deletes it.
- **Picture settings** (Options > PS5 > Picture): 1080p / 1440p / 4K, 60 or 120 Hz,
  V-Sync (off by default), frame rate up to 240, quality, antialiasing, shaders,
  low-memory mode.
- **Low input delay**: V-Sync off, uncapped update rate up to 240 FPS, controller
  read every frame.

What does not work: video cutscenes (no video decoder on the console), Discord, the
update checker and `.ndll` plugins. Codename's own HScript mods work as on PC.

Psych Engine and V-Slice mod support (converting them on install, running Psych Lua
scripts) is switched off for now, while the port is made to start on the console.
0.1.0 to 0.1.2 had it; it is in the git history (before 0.1.3) to bring back later.

## Install

1. Download `PPSA52210.zip` from the
   [latest release](https://github.com/Richie133/Friday-Night-Funkin-Codename-Ps5-port/releases).
2. Install it with your homebrew store or app installer, as any `PPSAxxxxx.zip` app
   folder (it needs a jailbroken console that runs native homebrew apps).
3. Copy your own Codename Engine 1.1.0 `assets` folder to `/data/codename-ps5/assets/`.
   Check that `/data/codename-ps5/assets/fonts/vcr.ttf` exists. Preserve capitalization.
   This step also applies when upgrading from 0.1.x. Back up saves and mods first.
4. Start "Codename Engine (PS5 port)". If the setup notification appears, check
   `/data/codename-ps5/logs/error.txt` for the missing path, then restart.

Mods go to `/data/codename-ps5/mods/`: the browser puts them there, and you can copy
Codename mod folders there over FTP too. Saves, options and logs are in
`/data/codename-ps5/`.

## Controls

| | Controller | Keyboard |
|---|---|---|
| Notes | D-pad, sticks, □ ✕ △ ○ | as on PC (WASD / arrows) |
| Select / back | ✕ / ○ | Enter / Esc |
| Pause | OPTIONS | Enter |
| Mod menu / mod browser (main menu) | □ / △ | Tab / F |
| Chart editor (in a song) | touchpad click | 7, in developer mode (as on PC) |
| Pointer | touchpad | mouse |

The CREATE button belongs to the system on a PS5, so the port does not use it.

## Building

Linux (or WSL) with Haxe 4.3.7, Neko, clang 18 and lld 18. The GitHub workflow
(`.github/workflows/build.yml`) does all of it, and publishes the zip for `v*` tags.

```sh
tools/setup-haxelibs.sh        # the Haxe libraries, at the commits the port uses
ps5/tools/build-ps5.sh         # -> dist/PPSA52210/ and dist/PPSA52210.zip
```

A Linux build of the port, for testing on PC:

```sh
cd engine  # place your own 1.1.0 assets folder here before a desktop test
haxelib run lime rebuild linux -release
haxelib run lime build linux -release
```

`engine/` is Codename Engine's source (commit in `engine/UPSTREAM_COMMIT`) with the
PS5 integration in `engine/source/funkin/ps5/` and platform checks in the engine.
CI builds with an empty asset directory and packages the port's own overlay.
See [the console build notes](ps5/README.md) and [upstream attribution](engine/NOTICE).

## Credits and licences

- [Codename Engine](https://github.com/CodenameCrew/CodenameEngine) by CodenameCrew
  (Apache-2.0, `engine/LICENSE-CodenameEngine.txt`), and Friday Night Funkin' by the
  Funkin' Crew. The game’s assets are separate from the engine code.
- HaxeFlixel, OpenFL, Lime, hxcpp and Codename's forks of them.
- [ps5-payload-sdk](https://github.com/ps5-payload-dev/sdk),
  [ps5-opengl](https://github.com/darkxex/ps5-opengl), the ps5-native-app-boilerplate
  and the PacBrew ports.

The port's own code is GPL-3.0-or-later (`LICENSE`); see `THIRD_PARTY_NOTICES.md` for
every part and its licence.
