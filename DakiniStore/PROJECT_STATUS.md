# DakiniStore project status

Last updated: 2026-12-26

| Component | Status | Notes |
|---|---|---|
| Native iPhone sideload app engine | Integrated upstream | Official SideStore source, pinned commit, AGPL-3.0 |
| IPA import / signing / installation | Upstream capability | Must be verified after signing and installing the DakiniStore IPA on the user's iPhone |
| App management | Upstream capability | Included in the upstream iOS project |
| On-device refresh architecture | Upstream capability | Uses LocalDevVPN / pairing setup; not yet verified in this DakiniStore build |
| CryptoDakini app display name | Implemented in build patch | `DakiniStore` |
| CryptoDakini bundle identifier | Implemented in build patch | `net.cryptodakini.DakiniStore` |
| Anisette default | Implemented in build patch | `https://ani.iloader.app` |
| Automated macOS/Xcode build | Added | GitHub Actions workflow; awaiting run result |
| Signed IPA for the user's Apple ID | Not yet | Artifact must be signed with DakiniLoader |
| Pairing and refresh on user's iPhone | Not yet verified | Requires one-time pairing setup and real-device test |

## Important

The previous 0.1.0 SwiftUI project is only an import-library prototype. The
active sideloading engine is the upstream SideStore implementation with a
reproducible CryptoDakini branding patch. The exact upstream source and AGPL
license are retained and credited. No claim is made that a build succeeds or
that on-device refresh works until the GitHub Actions build and iPhone tests
have completed.
