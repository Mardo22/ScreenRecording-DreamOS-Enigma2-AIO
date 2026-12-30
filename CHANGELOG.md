# Changelog — Screen Recording for Dreambox Two (DreamOS)

All notable changes to the DreamOS build. Designed by Mardo22 (SetTvBox4U).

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
