# Leafland Tree Finder

Find a tree in the Leafland stock sheet and see which nursery blocks it's in, on maps of Roberts, Whaka and Hendersons.

Every time you push to GitHub, this repo builds:
- an **Android app (APK)**, downloadable from the repo's **Releases** page
- a **web version** on GitHub Pages

## One-time setup

1. Create a new repository on github.com. A **private** repo is recommended (see the note below).
2. Upload everything in this folder. The `.github` folder must be included. If you upload with the web page's drag-and-drop, also drag in the `.github` folder; it's hidden on some computers.
3. Open the **Actions** tab. If GitHub asks, click **Enable workflows**.
4. Open **Settings → Pages** and set *Source* to **GitHub Actions**. Skip this step if you don't want the web version.
5. Wait about 5 minutes for the build. The APK then appears under **Releases** (on the right of the repo's front page) as `TreeFinder.apk`.

## Installing on an Android phone

1. Open the release on the phone and tap **TreeFinder.apk**.
2. Android will ask to allow installs from your browser. Allow it, then tap **Install**.
3. The app appears as **Tree Finder** with a green tree icon.

To update the app, push a change to GitHub, then download and install the new APK from Releases. It installs over the old one, and nothing gets lost.

## The stock sheet

The app reads this sheet live (**read-only**):
`https://docs.google.com/spreadsheets/d/1NfLJv1eXqQ9VAFjwxAa3BZ_twVncKnpDYhCTr8u1GyE` (tab gid 340866825)

That link is set in `www/index.html`, in `STOCK_SHEET_URL` near the top of the script.

The app runs on the phone without anyone signed in to Google, so the stock tab must be readable by link.

⚠️ **Don't use "Share → Anyone with the link".** That opens the whole spreadsheet, including Turnover + Targets, Est Profit, Lead Tracker, Complaints and the rest, to anyone who gets the link.

**Publish only the stock tab instead:**
1. In the sheet: **File → Share → Publish to web**.
2. Under *Link*, choose **Stock 2026** (not "Entire document") and **Comma-separated values (.csv)**.
3. Open **Published content & settings**, choose **Stock 2026** only, and keep *Automatically republish when changes are made* ticked.
4. Click **Publish** and copy the link (it looks like `…/spreadsheets/d/e/2PACX-…/pub?gid=340866825&single=true&output=csv`).
5. Put that link into `STOCK_SHEET_URL` in `www/index.html` and push to GitHub.

Publishing to the web doesn't change anything in the sheet, and nobody gets edit access. You can stop it any time from the same menu (**Stop publishing**). Anyone with the published link can still see the Stock 2026 tab, wholesale prices included.

If the sheet can't be reached (no signal, not shared), the app shows the saved 13 Nov snapshot (`www/snapshot.js`) with a yellow notice.

## What's in here

| Path | What it is |
|---|---|
| `www/` | The app itself: `index.html`, the block maps (`maps.js`), the offline snapshot |
| `capacitor.config.json` | Wraps the web app as an Android app (Capacitor 8) |
| `.github/workflows/build-apk.yml` | Builds the APK and attaches it to a Release |
| `.github/workflows/pages.yml` | Publishes `www/` to GitHub Pages |
| `android-assets/` | App icon, splash screen and the app's signing key |
| `scripts/android-icons.sh` | Copies the icon and splash into the Android build |

`android-assets/debug.keystore` is the key that signs the APK. It stays the same between builds, so updates install over the old app. Keep the repo private so nobody else can sign an app as "Tree Finder".

## Building on your own computer (optional)

You need Node 22+, Java 21 and Android Studio. Then run:

```
npm install
npx cap add android
./scripts/android-icons.sh
npx cap sync android
npx cap open android
```
