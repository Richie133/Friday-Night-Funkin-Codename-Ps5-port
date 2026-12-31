#!/usr/bin/env bash
# Fetches the Haxe libraries the port builds with, at the commits it was made
# against, into .deps/haxelib/ (or $HAXELIB_DEPS), and points haxelib at them.
#
#   tools/setup-haxelibs.sh            fetch what is missing
#   tools/setup-haxelibs.sh --update   also move existing checkouts to the pins
#
# Needs git, haxe and neko on PATH. Builds hxcpp's build tool and Lime's Linux
# tools (without a host native extension), and patches hxcpp and lime for the console
# (ps5/tools/patch-libs.py; the patches only act on -Dps5).
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
deps=${HAXELIB_DEPS:-$root/.deps/haxelib}
update=false
[[ ${1:-} == --update ]] && update=true

# name  url  commit  [subfolder haxelib should use]
libs=(
  "hxcpp https://github.com/CodenameCrew/cne-hxcpp bad14879738e11307a2008c42e3d50d7f1759de6"
  "lime https://github.com/CodenameCrew/cne-lime 282612f8e76c4948c66a51d0b74a74517442ce25"
  "openfl https://github.com/CodenameCrew/cne-openfl bb49d3216b7f1d3689b0df1e56b334828c543e30"
  "flixel https://github.com/CodenameCrew/cne-flixel 67f3aa4d7a512b1823a546a7f3f2da5740b4aa55"
  "flixel-addons https://github.com/CodenameCrew/cne-flixel-addons d3db164798299d9c25a6b898fcde6bb6ea0c1889"
  "flixel-animate https://github.com/CodenameCrew/cne-flixel-animate d572197c5c95351eb8c91e7a1093f06a846ff425"
  "hscript-improved https://github.com/CodenameCrew/hscript-improved fb65f75c2bffa0dfc2aa1e0b695bf01031bfe562"
  "hxWebSockets https://github.com/ianharrigan/hxWebSockets 264e1a630b15c8f28f3407dbded16c8dc20db796"
  "foxlite https://github.com/CodenameCrew/cne-puplite 9577654970d2dad7e92e2c6de503d972baf732eb"
  "markdown https://github.com/dpeek/haxe-markdown d4f20e8680441b1e3214b0e531307b3094283ed0"
  "nape-haxe4 https://github.com/HaxeFlixel/nape-haxe4 02ac91939af02457c0e8896472a04d04e94216c1 haxelib"
  "hxp https://github.com/openfl/hxp a060a749bfae3af190c50884cd89f89e5835abd6"
  "format https://github.com/HaxeFoundation/format 8922e1bc6630498ef3c64d90e0b58e733ea7219e"
  "svg https://github.com/openfl/svg e51f25adb17571031887d14c43edb1bd49e68172"
)

for tool in git haxe haxelib neko python3; do
  command -v "$tool" >/dev/null || { echo "missing $tool" >&2; exit 2; }
done
mkdir -p "$deps"
[[ -d $(haxelib config 2>/dev/null || echo /nonexistent) ]] || haxelib setup "$deps/.repo" >/dev/null

for entry in "${libs[@]}"; do
  read -r name url commit sub <<< "$entry"
  dir="$deps/$name"
  if [[ ! -d $dir/.git ]]; then
    echo "==> $name"
    git init -q "$dir"
    git -C "$dir" remote add origin "$url"
    git -C "$dir" fetch -q --depth 1 origin "$commit"
    git -C "$dir" checkout -q FETCH_HEAD
  elif $update && [[ $(git -C "$dir" rev-parse HEAD) != "$commit" ]]; then
    echo "==> $name -> ${commit:0:10}"
    git -C "$dir" fetch -q --depth 1 origin "$commit"
    git -C "$dir" checkout -q -f FETCH_HEAD
  fi
  haxelib dev "$name" "$dir${sub:+/$sub}" >/dev/null
done

# lime's native libraries (SDL, OpenAL Soft, ...) are git submodules
if [[ ! -f $deps/lime/project/lib/sdl/CMakeLists.txt || ! -f $deps/lime/project/lib/sdl_image/CMakeLists.txt ]] || $update; then
  echo "==> lime submodules"
  git -C "$deps/lime" submodule update --init --depth 1 --jobs 4
fi

# SDL_image now compiles its own nested WebP submodule.
git -C "$deps/lime/project/lib/sdl_image" submodule update --init --depth 1 external/libwebp

python3 "$root/ps5/tools/patch-libs.py" "$deps/lime" "$deps/hxcpp" "$root"

# hxcpp's build tool (it is patched above, so it is built here)
if [[ ! -f $deps/hxcpp/hxcpp.n || $deps/hxcpp/tools/hxcpp/BuildTool.hx -nt $deps/hxcpp/hxcpp.n ]]; then
  echo "==> hxcpp build tool"
  (cd "$deps/hxcpp/tools/hxcpp" && haxe compile.hxml)
fi
# Only the command-line project generator runs on Linux. Disable native
# calls here so bootstrap never tries to load a missing host lime.ndll.
(cd "$deps/lime/tools" && haxe tools.hxml -D disable-cffi && haxe run.hxml)
echo "Haxe libraries ready in $deps"
