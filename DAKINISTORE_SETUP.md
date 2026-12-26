# DakiniStore first-time setup (Windows + iPhone)

This is the one-time PC setup. After pairing and WireGuard are working, DakiniStore can refresh its apps from the iPhone without reconnecting to the PC. iOS controls background time, so refresh is best-effort rather than guaranteed at an exact hour.

## 1. Install DakiniStore

1. Download the successful build artifact from [GitHub Actions](https://github.com/cryptoDakini/unknown/actions/runs/51957604906). Open the **DakiniStore-iOS-1** artifact ZIP and extract `DakiniStore.ipa`.
2. Open **DakiniLoader 0.1.7** on Windows.
3. Connect the iPhone by USB, unlock it, and tap **Trust** if asked.
4. Select `DakiniStore.ipa` and click **SIGN & INSTALL**.
5. On the iPhone, open **Settings → General → VPN & Device Management**. Trust the developer entry for the Apple Account used to sign the app.
6. Open **Settings → Privacy & Security → Developer Mode**, turn it on, and allow the restart if iOS asks.

The IPA from GitHub Actions is a build artifact, not pre-signed to your Apple Account. DakiniLoader must sign it before iOS will run it.

## 2. Create the one-time iPhone pairing file

1. On Windows, install [iTunes for Windows](https://www.apple.com/itunes/) if Apple device drivers are not already installed.
2. Download the [idevice_pair Windows GUI](https://github.com/jkcoxson/idevice_pair/releases/download/v1.2.0/idevice_pair--windows-x86_64.exe).
3. Connect and unlock the iPhone. Open idevice_pair and tap **Trust** on the iPhone if asked.
4. Select your iPhone, choose **Remote Pairing**, then create the pairing file and save it on the PC. Keep the iPhone unlocked during pairing.
5. Move that file to the iPhone using iCloud Drive or another file-transfer method.
6. In DakiniStore open **Settings → Advanced → Pairing File Management**. Under **Remote Pairing File**, choose **Import / Replace File** and select the file you moved to the iPhone.

The pairing file gives DakiniStore permission to communicate with the paired iPhone's local services. Keep it private; do not share it.

## 3. Set up the free WireGuard tunnel

Apple removed LocalDevVPN from the App Store in December 2026. DakiniStore's included SideStore engine has the WireGuard/EMProxy route, so use the free **WireGuard** app from the App Store instead.

1. Install [WireGuard from the App Store](https://apps.apple.com/app/wireguard/id1441195209).
2. In DakiniStore open **Settings → User Customizations**.
3. Find **Export WireGuard Config** and export the configuration file to Files.
4. Open WireGuard, tap **+ → Create from file or archive**, and select the exported `SideStore.conf`.
5. Allow iOS to add the VPN configuration. Turn on the new SideStore tunnel in WireGuard.
6. Return to DakiniStore → **Settings → User Customizations** and turn on **EMProxy (WireGuard) Server**. Accept the restart prompt, then open DakiniStore again.

The WireGuard tunnel is a local connection back to the iPhone; it is not a commercial VPN service and is not intended to route your normal internet traffic. Turn the tunnel on before installing or refreshing apps. After an iPhone restart, check that WireGuard is on.

## 4. Configure Apple sign-in before the first login

Because Anisette servers can temporarily fail, do this before entering your Apple Account:

1. If the welcome screen asks you to sign in, choose **Setup Later** to reach the main app.
2. Open **Settings → User Customizations** and switch **On-Device Anisette** OFF. Accept the restart prompt.
3. Open **Settings → Anisette Servers** and select **SideStore (New)**.
4. On the Anisette Servers screen, switch **Enable Auto Rotation** OFF.
5. Return to **Settings → User Customizations → Anisette Client Configuration**.
6. Scroll to **Remote Server Sync**, tap **Fetch**, then tap **Save as Overrides**.
7. Return to **User Customizations**, tap **Reset adi.pb**, and leave **Keep header customizations** checked.
8. Reopen DakiniStore and sign in with the Apple Account used in DakiniLoader.

These are the current SideStore troubleshooting steps for Anisette login failures. If the selected server is temporarily unavailable, the maintained server list includes other alternatives; do not keep retrying against a server returning an HTML 503 or an unparseable response.

## 5. Sign in and import your apps

1. Open DakiniStore and sign in with the same Apple Account you used in DakiniLoader.
2. Open **My Apps** and refresh DakiniStore once when it shows the 7-day counter. This completes the first setup.
3. Tap the **+** / import action in DakiniStore and choose an IPA from Files. Follow the signing/install prompts.
4. Keep the WireGuard tunnel available when you refresh.

## Free Apple Account limits

Apple's free Personal Team allows up to **3 apps installed at once**, **10 App IDs**, and provisioning profiles that expire after **7 days**. DakiniStore can renew apps on-device, but it cannot remove Apple's limits. iOS also decides when background refresh is allowed; open DakiniStore and refresh manually before expiry if it has not refreshed by itself.

## What is included in this build

- CryptoDakini display name: `DakiniStore`
- Bundle ID: `net.cryptodakini.DakiniStore`
- Upstream Anisette default: `https://ani.sidestore.io`; select **SideStore (New)** before signing in.
- SideStore signing, IPA install, app management, pairing and refresh engine (AGPL-3.0)

The app is an independently branded community build based on SideStore; it is not affiliated with Apple or the SideStore project. See [DakiniStore/UPSTREAM.md](DakiniStore/UPSTREAM.md) for license and source details.
