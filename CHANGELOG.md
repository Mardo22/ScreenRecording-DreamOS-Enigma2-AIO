# Changelog — Screen Recording for Dreambox Two (DreamOS)

All notable changes to the DreamOS build. Designed by Mardo22 (SetTvBox4U).

## 0.6.8
- **The automatic update can now be switched on or off** in the plugin's Settings (Settings → "Automatic update").
- **Safer update download.** The update check now verifies GitHub's TLS security certificate, so a spoofed or tampered download is refused — nothing unverified is ever installed (the package is still additionally checked by SHA256).

## 0.6.7
- **Online update check (opt-in, "offer and wait").** When the plugin opens it quietly checks this public GitHub page for a newer version. If there is one, it shows what is new and offers to install it — nothing is installed without your confirmation.
- The downloaded package is verified by **SHA256** before it is installed; after a successful install the plugin offers to restart Enigma2.
- Runs entirely in the background (never blocks the on-screen menu) and silently does nothing if the box is offline. Can be turned off in the plugin's settings.

## 0.6.6
- **More reliable merging.** The receiver keeps about 1.2 GB of RAM reserved for the video layer (Full HD / WQHD skin), so very little RAM is free during a merge. Merging now also counts the free swap, so it no longer stops with a "not enough memory" error on heavy 4K / WQHD channels.
- If the channel audio cannot be copied straight into the MKV (for example AAC inside a `.ts` stream), it is **re-encoded automatically** — or, as a last resort, the picture is saved without audio — instead of the merge failing (ffmpeg "exit code 1").
- **Arabic** (العربية) is now also listed in the Settings → Language help line.
- Merge time (threads capped so the box stays responsive): a clean Full HD / HD channel is roughly 3–5× the recording length; a 4K / WQHD channel, or a damaged stream, takes longer.

## 0.6.5
- **"Watch on phone & PC"** page rewritten: browse all recordings on `/media` (Recordings / Movies / all drives), breadcrumbs, search, download over the home network, newest first.
- Each recording can be opened in **VLC** (a dialog with the stream link; "Open VLC app" on a phone, `.m3u` on a PC) — plays instead of only downloading. VLC and Download buttons spaced apart so they are easy to tap.
- Shows all recordings (video files – MP4, TS, MKV, …; only media files are listed/served). Header with logo and free space; home network only, read-only, no login, no upload.

## 0.6.4
- New **Merging / Converting** window: OK is only a "please wait" note, red = Cancel, green = Exit (keeps running in the background).
- Free HDD space also shown in the Recordings window; email shown under the YouTube link.
- Stronger disk check — never records to flash, RAM or a network drive automatically; a manual writable NAS still works.
- Fix: the merge no longer failed when the chosen folder was the receiver's flash ([Errno 13]); a real disk (HDD/USB) is picked.

## 0.6.3
- One-page main window — all options (720p, 1080p, OSD only, Watch, About, Start delay) on a single screen.
- First start tells you the recordings folder; HDD/USB can be chosen.

## 0.6.2
- **IPTV / stream** channels record correctly (a proper User-Agent is sent so the stream is not refused with HTTP 403).

## 0.6.1
- **Arabic** language added (English / Slovensky / Deutsch / العربية), right-to-left layout; button names under the colour buttons.

## 0.6.0
- Protected content (Netflix/DRM): the channel is still recorded, the protected video is not — the recorder tells you and keeps going.
