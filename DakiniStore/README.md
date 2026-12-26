# DakiniStore — CryptoDakini iPhone app manager

DakiniStore is being built as a branded iPhone sideloading manager. Instead of
pretending a normal sandboxed iOS app can install arbitrary apps by itself, it
uses the real, open-source SideStore on-device signing/install/refresh engine
as its foundation.

## What this project provides

- Import IPA files from the iPhone Files app.
- Sign and install IPA packages with an Apple developer account.
- Manage installed apps and provisioning state.
- Refresh app signatures using the on-device pairing / VPN architecture.
- Anisette server configuration, with iLoader's Mac-ADI server as the default.

These are upstream-engine capabilities; DakiniStore's current release is a
rebranded build, not a new independent sideloading engine. The custom SwiftUI
IPA-library prototype from source 0.1.0 is retained in the repository as a
reference only.

## Build

The repository's GitHub Actions workflow builds the iPhone IPA on Apple's Xcode
build runner. A push to `main` that changes `DakiniStore/**` starts the workflow;
`workflow_dispatch` can also start it manually.

The workflow checks out the exact SideStore source commit and its submodules,
applies the reproducible CryptoDakini branding patch, builds the upstream
project, and uploads `DakiniStore.ipa` plus the source license and build notes.

See [the upstream/license note](UPSTREAM.md) before redistributing builds.

## Install and first setup

The workflow output is an ad-hoc/fake-signed IPA, not an IPA signed to your
Apple ID. Use DakiniLoader to sign and install it with your Apple ID. The
on-device refresh system also needs the one-time pairing/setup expected by
SideStore. Do not assume refresh is ready until the app's pairing/setup page
reports success.

## Apple account limits

A free Personal Team is subject to Apple's limits, including the maximum number
of simultaneously installed apps and weekly App ID creation limits. A free
provisioning profile also expires after a short period. Background refresh is
best-effort and remains controlled by iOS; it cannot be guaranteed at an exact
time or while the phone is unavailable.

## Source and status

- `scripts/brand_upstream.py` — branding patch applied at build time.
- `scripts/build-on-macos.sh` — reproducible Xcode build/package script.
- `iOS/` — original 0.1.0 native SwiftUI
IPA-library prototype, retained for reference and not the active sideloading engine.
