# Upstream engine and license

DakiniStore's install/sign/refresh implementation is based on the official
[SideStore](https://github.com/SideStore/SideStore) iOS project. The build uses
the exact upstream commit pinned in `scripts/brand_upstream.py` and in the
GitHub Actions workflow. The upstream project is licensed under the GNU Affero
General Public License version 3 (AGPL-3.0).

The build applies a small, reproducible branding patch:

- Home Screen display name: **DakiniStore**
- Bundle identifier: `net.cryptodakini.DakiniStore`
- App group: `group.net.cryptodakini.DakiniStore`
- Preserve the upstream Anisette default: `https://ani.sidestore.io`; the user can select **SideStore (New)** from the maintained server catalog for sign-in.

It does not remove SideStore attribution, upstream license terms, source files,
or third-party notices. The build artifact includes the upstream README and
AGPL license. The build script and patch remain in this repository so the
modified build can be reproduced.

DakiniStore is an independent community rebrand and is not affiliated with or
endorsed by SideStore or Apple.
