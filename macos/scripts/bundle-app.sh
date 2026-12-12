#!/usr/bin/env bash
# Builds macos/.build/Made.app via Made.xcodeproj (with embedded MadeKernelService.xpc and Helpers)
# and applies inside-out code signing for distribution or local execution.
set -euo pipefail

pkg_dir=$(cd "$(dirname "$0")/.." && pwd)
repo_root=$(cd "$pkg_dir/.." && pwd)
project="$repo_root/Made.xcodeproj"
derived_data="$pkg_dir/.build/Xcode"
packages_dir="$pkg_dir/.build"
configuration="${CONFIGURATION:-Debug}"
app="$pkg_dir/.build/Made.app"
service="$app/Contents/XPCServices/MadeKernelService.xpc"

VERSION="${VERSION:-0.1.0}"
BUILD_NUMBER="${BUILD_NUMBER:-1}"
SIGNING_IDENTITY="${SIGNING_IDENTITY:--}"

if [ ! -d "$project" ]; then
    echo "bundle-app: $project is missing; run 'make xcode' first" >&2
    exit 1
fi

xcode_args=(
    -project "$project"
    -scheme Made
    -destination "platform=macOS"
    -configuration "$configuration"
    -derivedDataPath "$derived_data"
    -clonedSourcePackagesDirPath "$packages_dir"
    "MARKETING_VERSION=$VERSION"
    "CURRENT_PROJECT_VERSION=$BUILD_NUMBER"
)

if [ "$SIGNING_IDENTITY" = "-" ]; then
    xcode_args+=(
        CODE_SIGN_STYLE=Manual
        CODE_SIGN_IDENTITY=-
        CODE_SIGNING_REQUIRED=NO
        AD_HOC_CODE_SIGNING_ALLOWED=YES
    )
else
    xcode_args+=(
        CODE_SIGN_STYLE=Manual
        "CODE_SIGN_IDENTITY=$SIGNING_IDENTITY"
    )
fi

xcodebuild "${xcode_args[@]}" build

built_app="$derived_data/Build/Products/$configuration/Made.app"
if [ ! -d "$built_app" ]; then
    echo "bundle-app: expected built app at $built_app" >&2
    exit 1
fi

rm -rf "$app"
mkdir -p "$(dirname "$app")"
ditto "$built_app" "$app"

# Ensure Contents/Helpers and THIRD_PARTY_NOTICES.md are present in the copied bundle
mkdir -p "$app/Contents/Helpers"
if [ -f "$pkg_dir/Support/THIRD_PARTY_NOTICES.md" ] && [ ! -f "$app/Contents/Resources/THIRD_PARTY_NOTICES.md" ]; then
    cp "$pkg_dir/Support/THIRD_PARTY_NOTICES.md" "$app/Contents/Resources/THIRD_PARTY_NOTICES.md"
fi

# Sign inside-out: helper binaries first, then the embedded XPC service, then the enclosing app bundle
sign_args=(--force --sign "$SIGNING_IDENTITY" --options runtime)
if [ "$SIGNING_IDENTITY" != "-" ]; then
    sign_args+=(--timestamp)
fi

if [ -d "$app/Contents/Helpers" ]; then
    for helper in "$app/Contents/Helpers"/*; do
        if [ -f "$helper" ]; then
            codesign "${sign_args[@]}" "$helper"
            codesign --verify --strict "$helper"
        fi
    done
fi

# Preserve Xcode-merged entitlements (e.g. Enhanced Security on Release builds) when re-signing.
app_entitlements="$pkg_dir/Support/MadeApp.entitlements"
merged_entitlements=$(mktemp "${TMPDIR:-/tmp}/made-app-entitlements.XXXXXX.plist")
trap 'rm -f "$merged_entitlements"' EXIT
if codesign -d --entitlements :- "$built_app" > "$merged_entitlements" 2>/dev/null && [ -s "$merged_entitlements" ]; then
    app_entitlements="$merged_entitlements"
fi

codesign "${sign_args[@]}" --entitlements "$pkg_dir/Support/MadeKernelService.entitlements" "$service"
codesign --verify --strict "$service"

codesign "${sign_args[@]}" --entitlements "$app_entitlements" "$app"
codesign --verify --deep --strict "$app"

echo "bundle-app: built and signed $app (config $configuration, version $VERSION, build $BUILD_NUMBER, identity $SIGNING_IDENTITY)"
