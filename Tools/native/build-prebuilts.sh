#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Build every static library in TMessagesProj/jni/prebuild/lib/<abi>/ from source.
#
# Sources are the git submodules under TMessagesProj/jni (BoringSSL, FFmpeg,
# libvpx, dav1d, opus, openh264, tdlib, tlottie, wallet-engine and the Rust/widget engines). Each one
# is pinned to an exact commit by the superproject, and git verifies every
# object by its hash on checkout, so the inputs are fixed by this repository's
# history. The actual per-library build logic is upstream's
# TMessagesProj/jni/prebuild/build_*.sh; this wrapper only checks the host,
# prepares the submodules and Rust toolchains, and runs build_all.sh.
#
# Usage:
#   Tools/native/build-prebuilts.sh            # all ABIs
#   ABIS="arm64-v8a" Tools/native/build-prebuilts.sh
#   Tools/native/build-prebuilts.sh --print-key   # cache key inputs only
#   Tools/native/build-prebuilts.sh --offline     # prepared sources/toolchains only
#
# Host requirements (Linux x86_64 or macOS): Android NDK 27.2.12479018, cmake,
# ninja, make, nasm, meson, pkg-config, gperf, python3, perl, patch, rustup.

set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
JNI="$ROOT/TMessagesProj/jni"
PREBUILD="$JNI/prebuild"

# Include all native source pins, including the Rust engines and their nested sources.
mapfile -t SUBMODULES < <(git -C "$ROOT" config --file .gitmodules --get-regexp '^submodule\..*\.path$' | awk '$2 ~ /^TMessagesProj\/jni\// {print $2}')
RUST_ANDROID_TARGETS=(aarch64-linux-android armv7-linux-androideabi x86_64-linux-android i686-linux-android)

# Everything that determines the output: submodule commits, build scripts,
# patches, this wrapper and the pinned toolchain versions.
print_key() {
    (
        cd "$ROOT"
        git ls-tree HEAD TMessagesProj/jni .gitmodules
        find TMessagesProj/jni/prebuild -maxdepth 1 -name '*.sh' -print0 | sort -z | xargs -0 sha256sum
        if [[ -d TMessagesProj/jni/prebuild/patches ]]; then
            find TMessagesProj/jni/prebuild/patches -type f -print0 | sort -z | xargs -0 sha256sum
        fi
        sha256sum Tools/native/build-prebuilts.sh Tools/native/check-prebuilts.sh Tools/native/rust-env.sh
        echo "NDK=${NDK_VERSION:-27.2.12479018} RUST_PINS=$(cat "$JNI/rust-bundle/rust-toolchain.toml" "$JNI/twidget/rust/rust-toolchain.toml" "$JNI/gram-wallet/rust-toolchain.toml" | sha256sum | cut -d' ' -f1) ABIS=${ABIS:-all} API=${API:-21} SOURCE_DATE_EPOCH=${SOURCE_DATE_EPOCH:-1}"
    )
}

offline=false
case "${1:-}" in
    --print-key) print_key; exit 0 ;;
    --offline) offline=true ;;
    '') ;;
    *) echo "Usage: $0 [--print-key|--offline]" >&2; exit 2 ;;
esac

if "$offline"; then
    # Ayuless: F-Droid's build phase must not fetch sources or toolchains.
    export CARGO_NET_OFFLINE=true RUSTUP_AUTO_INSTALL=0 RUSTUP_NO_UPDATE_CHECK=1
fi

missing=()
for tool in cmake ninja make nasm meson pkg-config gperf python3 perl patch; do
    command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
done
if (( ${#missing[@]} )); then
    echo "ERROR: missing host tools: ${missing[*]}" >&2
    echo "       Debian/Ubuntu: sudo apt-get install cmake ninja-build make nasm meson pkg-config gperf python3 perl patch" >&2
    echo "       Rust: https://rustup.rs" >&2
    exit 1
fi

if "$offline"; then
    echo "==> Checking prepared source submodules"
    submodule_status="$(git -C "$ROOT" submodule status --recursive -- "${SUBMODULES[@]}")"
    # Upstream explicitly disables JS conformance corpora; they are not build inputs.
    submodule_status="$(grep -vE '/(tests/)?test262( |$)' <<< "$submodule_status" || true)"
    if grep -qE '^[-+U]' <<< "$submodule_status"; then
        echo "ERROR: offline build requires all native submodules at their pinned commits" >&2
        exit 1
    fi
else
    echo "==> Initialising pinned source submodules"
    git -C "$ROOT" submodule update --init --recursive --depth 1 "${SUBMODULES[@]}"
fi

# Upstream's two engine bundles and the host bindings use pinned rustup toolchains.
mapfile -t rust_toolchains < <(sed -n 's/^channel *= *"\(.*\)"/\1/p' "$JNI/rust-bundle/rust-toolchain.toml" "$JNI/twidget/rust/rust-toolchain.toml" "$JNI/gram-wallet/rust-toolchain.toml" | sort -u)
for toolchain in "${rust_toolchains[@]}"; do
    if ! rustup run "$toolchain" rustc --version >/dev/null 2>&1; then
        if "$offline"; then
            echo "ERROR: provision Rust $toolchain before the offline build" >&2
            exit 1
        fi
        rustup toolchain install "$toolchain" --profile minimal
    fi
    if ! "$offline"; then
        rustup target add --toolchain "$toolchain" "${RUST_ANDROID_TARGETS[@]}"
    fi
done

echo "==> Building prebuilt libraries (this takes a while)"
"$PREBUILD/build_all.sh"

"$ROOT/Tools/native/check-prebuilts.sh"

echo "==> Produced archives"
find "$PREBUILD/lib" -name '*.a' -print0 | sort -z | xargs -0 ls -l
