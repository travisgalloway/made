.PHONY: all help setup xcode build build-core build-tests test test-affected test-ui test-viewport bundle package run run-mcp clean ci-local hooks fetch-helpers

PKG_PATH := macos
BASE_REF ?= origin/main
CONFIG ?= Debug
XCODE_PROJECT := Made.xcodeproj
XCODE_SCHEME := Made
XCODE_DERIVED_DATA := $(PKG_PATH)/.build/Xcode
XCODE_PACKAGES_DIR := $(PKG_PATH)/.build
# Swift Build compiles Shaders.metal; the native build system (the Swift 6.3 default) only copies it.
SWIFT_FLAGS := --package-path $(PKG_PATH) --build-system swiftbuild
APP_BINARY := $(PKG_PATH)/.build/Made.app/Contents/MacOS/Made

all: build

help:
	@echo "Available make targets for made:"
	@echo "  make setup          Install the Metal Toolchain and the git hooks"
	@echo "  make xcode          Regenerate Made.xcodeproj from project.yml via XcodeGen"
	@echo "  make build          Build Made.app (with embedded MadeKernelService.xpc) via Made.xcodeproj"
	@echo "  make build-core     Build SwiftPM MadeCore library directly"
	@echo "  make build-tests    Build application targets and unit test suite"
	@echo "  make test           Run all unit tests (or 'make test FILTER=<name>')"
	@echo "  make test-affected  Run affected unit tests against BASE_REF (default: origin/main)"
	@echo "  make test-ui        Run XCUITest UI tests (or 'make test-ui FILTER=<name>')"
	@echo "  make test-viewport  Run Metal 4 XCUITest viewport tests (or 'make test-viewport FILTER=<name>')"
	@echo "  make bundle         Build and sign macos/.build/Made.app via Made.xcodeproj"
	@echo "  make package        Package .dmg and .zip release distribution archives (dry-run)"
	@echo "  make fetch-helpers  Download or verify pinned arm64 CAE solver and mesher binaries"
	@echo "  make run            Launch the bundled Made.app GUI application"
	@echo "  make run-mcp        Run the bundled Made.app with embedded MCP server on stdio"
	@echo "  make clean          Clean Xcode and SwiftPM build artifacts and caches"
	@echo "  make ci-local       Run full build-tests and test suite locally"
	@echo "  make hooks          Install the pre-commit and pre-push hooks that run the Metal test suites"

xcode:
	xcodegen generate --spec project.yml

build:
	xcodebuild -project $(XCODE_PROJECT) -scheme $(XCODE_SCHEME) -destination "platform=macOS" -configuration $(CONFIG) -derivedDataPath $(XCODE_DERIVED_DATA) -clonedSourcePackagesDirPath $(XCODE_PACKAGES_DIR) build

build-core:
	swift build $(SWIFT_FLAGS)

build-tests:
	swift build $(SWIFT_FLAGS) --build-tests

test:
ifdef FILTER
	swift test $(SWIFT_FLAGS) --filter "$(FILTER)"
else
	swift test $(SWIFT_FLAGS)
endif

test-affected:
	$(PKG_PATH)/scripts/test-affected.sh --base-branch $(BASE_REF) --mode unit

fetch-helpers:
	$(PKG_PATH)/scripts/fetch-helpers.sh

bundle:
	CONFIGURATION=$(CONFIG) $(PKG_PATH)/scripts/bundle-app.sh

package:
	$(PKG_PATH)/scripts/package-release.sh --dry-run

test-ui: bundle
ifdef FILTER
	xcodebuild test -project $(XCODE_PROJECT) -scheme $(XCODE_SCHEME) -destination "platform=macOS" -derivedDataPath $(XCODE_DERIVED_DATA) -clonedSourcePackagesDirPath $(XCODE_PACKAGES_DIR) $(if $(findstring MadeUITests/,$(FILTER)),-only-testing:$(FILTER),-only-testing:MadeUITests/$(FILTER))
else
	xcodebuild test -project $(XCODE_PROJECT) -scheme $(XCODE_SCHEME) -destination "platform=macOS" -derivedDataPath $(XCODE_DERIVED_DATA) -clonedSourcePackagesDirPath $(XCODE_PACKAGES_DIR) -only-testing:MadeUITests
endif

test-viewport: bundle
ifdef FILTER
	MADE_UI_REQUIRE_METAL4=1 xcodebuild test -project $(XCODE_PROJECT) -scheme $(XCODE_SCHEME) -destination "platform=macOS" -derivedDataPath $(XCODE_DERIVED_DATA) -clonedSourcePackagesDirPath $(XCODE_PACKAGES_DIR) $(if $(findstring MadeUITests/,$(FILTER)),-only-testing:$(FILTER),-only-testing:MadeUITests/$(FILTER))
else
	MADE_UI_REQUIRE_METAL4=1 xcodebuild test -project $(XCODE_PROJECT) -scheme $(XCODE_SCHEME) -destination "platform=macOS" -derivedDataPath $(XCODE_DERIVED_DATA) -clonedSourcePackagesDirPath $(XCODE_PACKAGES_DIR) -only-testing:MadeUITests/ViewportSelectionUITests
endif
	mkdir -p $(PKG_PATH)/.build/viewport-pass
	touch $(PKG_PATH)/.build/viewport-pass/$$(git rev-parse HEAD^{tree})

# Runs the bundle's executable directly, so stdout and logs stay in this terminal.
run: bundle
	$(APP_BINARY)

run-mcp: bundle
	$(APP_BINARY) --mcp-stdio

clean:
	swift package --package-path $(PKG_PATH) clean
	rm -rf $(PKG_PATH)/.build

ci-local: build-tests test

hooks:
	git config core.hooksPath .githooks

setup: hooks
	xcodebuild -downloadComponent MetalToolchain
