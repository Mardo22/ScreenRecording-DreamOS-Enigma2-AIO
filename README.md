# Screen Recording 0.6.8 for Dreambox Two (DreamOS)

**Record what your receiver shows – the menus alone, or the menus together with the playing channel – into one video file, with your remote.**

> [!CAUTION]
> **⚠️ We do not support illegal viewing, sharing or distribution of TV channels. This plugin and all our videos are for educational purposes only.**<br>
> **⚠️ نحن لا ندعم المشاهدة أو المشاركة أو النشر غير القانوني للقنوات التلفزيونية. هذه الإضافة وجميع فيديوهاتنا لأغراض تعليمية فقط.**<br>
> **⚠️ Nepodporujeme nelegálne sledovanie, zdieľanie ani šírenie TV kanálov. Plugin aj všetky naše videá slúžia len na vzdelávacie účely.**<br>
> **⚠️ Wir unterstützen kein illegales Ansehen, Teilen oder Verbreiten von TV-Sendern. Dieses Plugin und alle unsere Videos dienen nur Lernzwecken.**<br>
> **⚠️ Ní thacaímid le féachaint, comhroinnt ná scaipeadh mídhleathach cainéal teilifíse. Is chun críocha oideachais amháin atá an breiseán seo agus ár bhfíseáin go léir.**

🌐 **English** · [العربية – Arabic](README_AR.md)

**Designed by Mardo22** · YouTube: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)** · Contact: settvbox4u@gmail.com

For about 16 years of Enigma2 – and since the first 4K receivers – you could only take a **picture** of the screen. **Screen Recording records the screen itself as a real video.** It is made for tutorials: start it from the plugin menu, do what you want to show, stop it, and the finished video is saved on the hard disk. A message on the TV tells you when it is ready.

**Current version: 0.6.8** – compiled package for **Dreambox Two · DreamOS · aarch64** (the receiver does not need to build anything).

## Three recording modes
| Mode | What is recorded | Result |
|---|---|---|
| **HD 720p** | channel + menus in 1280×720 | the same as FHD, a smaller video; merged into one MKV on the box after you stop |
| **FHD 1080p** | channel in original quality with all audio tracks + menus in 1920×1080 | merged into one MKV on the box in the background after you stop |
| **OSD only** | only the menus / EPG / infobar (no TV picture) | a lossless `.mov` for editing, plus an MKV for the TV |

Recordings are saved in `/media/hdd/movie/ScreenRecording` (the folder can be changed in Settings; HDD or USB is chosen automatically, never the receiver's flash).
**The TV picture is never read from the screen** – the channel is copied from the receiver's own stream.

## What else it can do
- **IPTV / streams** – records IPTV channels too (sends a proper User-Agent so the stream is not refused).
- **Watch on phone & PC** – opens a small page on your home network (`http://<box>:9876`): browse all recordings on `/media`, download them to a phone or PC over Wi‑Fi, or open them straight in **VLC**. Home network only, read-only, no login, no upload.
- **Protected content (Netflix/DRM)** – the channel is still recorded; a protected video is not (the recorder tells you and keeps going).
- **Languages** – English · العربية (Arabic, right-to-left) · Slovensky · Deutsch.
- **Clean recording** – the small `S.REC` sign in the corner is placed outside the recorded area.

## Screenshots
| Main window | Settings |
|---|---|
| ![](docs/images/01-main.png) | ![](docs/images/02-settings.png) |
| **Recordings list** | **Recording in progress** |
| ![](docs/images/03-recordings.png) | ![](docs/images/09-recording.png) |
| **Watch on phone & PC** | **About** |
| ![](docs/images/05-phone.png) | ![](docs/images/06-about.png) |

More screenshots (English and Arabic) are in [`screenshots/`](screenshots/).

## Tested
✅ **Dreambox Two · DreamOS 5.0 · Python 2.7 · aarch64** — tested on the **Titanium AIO** and **Gemini AIO** images.

All three modes recorded with audio; the menus and the live channel are captured together.

## Installation
This is a **closed, compiled** package (`.deb`, aarch64). Install it by hand on the receiver:

1. Copy `releases/0.6.8/enigma2-plugin-extensions-screenrecording_0.6.8_arm64.deb` to `/tmp` on the receiver (FTP, user `root`).
2. Connect by telnet / SSH as `root` and run:
   ```sh
   dpkg -i /tmp/enigma2-plugin-extensions-screenrecording_0.6.8_arm64.deb
   ```
3. Restart the GUI: `systemctl restart enigma2` (or restart Enigma2 from the menu).
4. The plugin appears in the blue **Extensions** menu and in **Menu → Plugins**.

You can check the download first with `sha256sum` against [`releases/0.6.8/SHA256SUMS.txt`](releases/0.6.8/SHA256SUMS.txt).

## User guide
Illustrated guides for 0.6.8 (English / العربية / Slovensky / Deutsch) are in preparation.

## License
Free to use in compiled form. See [LICENSE](LICENSE). Decompiling, modifying or selling is not allowed.

**Designed by Mardo22** · [SetTvBox4U on YouTube](https://www.youtube.com/@SetTvBox4U) · settvbox4u@gmail.com
