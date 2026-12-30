<div dir="rtl">

# تسجيل الشاشة 0.6.6 لجهاز Dreambox Two (نظام DreamOS)

**سجّل ما يظهر على جهاز الاستقبال – القوائم وحدها، أو القوائم مع القناة التي تعمل – في ملف فيديو واحد، باستخدام جهاز التحكم.**

> [!CAUTION]
> **⚠️ نحن لا ندعم المشاهدة أو المشاركة أو النشر غير القانوني للقنوات التلفزيونية. هذه الإضافة وجميع فيديوهاتنا لأغراض تعليمية فقط.**<br>
> **⚠️ We do not support illegal viewing, sharing or distribution of TV channels. This plugin and all our videos are for educational purposes only.**<br>
> **⚠️ Nepodporujeme nelegálne sledovanie, zdieľanie ani šírenie TV kanálov. Plugin aj všetky naše videá slúžia len na vzdelávacie účely.**<br>
> **⚠️ Wir unterstützen kein illegales Ansehen, Teilen oder Verbreiten von TV-Sendern. Dieses Plugin und alle unsere Videos dienen nur Lernzwecken.**<br>
> **⚠️ Ní thacaímid le féachaint, comhroinnt ná scaipeadh mídhleathach cainéal teilifíse. Is chun críocha oideachais amháin atá an breiseán seo agus ár bhfíseáin go léir.**

🌐 [English](README.md) · **العربية**

**تصميم Mardo22** · يوتيوب: **[SetTvBox4U](https://www.youtube.com/@SetTvBox4U)** · للتواصل: settvbox4u@gmail.com

طوال نحو 16 عامًا من Enigma2 – ومنذ أول أجهزة 4K – لم يكن ممكنًا سوى التقاط **صورة** للشاشة. **إضافة تسجيل الشاشة تسجّل الشاشة نفسها كفيديو حقيقي.** إنها مصنوعة للشروحات: شغّلها من قائمة الإضافات، نفّذ ما تريد عرضه، أوقفها، ويُحفظ الفيديو الجاهز على القرص الصلب. تظهر رسالة على التلفاز عندما يصبح جاهزًا.

**الإصدار الحالي: 0.6.6** – حزمة مُجمّعة لجهاز **Dreambox Two · DreamOS · aarch64** (لا يحتاج الجهاز إلى بناء أي شيء).

## ثلاثة أوضاع للتسجيل
| الوضع | ما يُسجَّل | النتيجة |
|---|---|---|
| **HD 720p** | القناة + القوائم بدقة 1280×720 | مثل FHD لكن أصغر؛ يُدمج في ملف MKV واحد على الجهاز بعد الإيقاف |
| **FHD 1080p** | القناة بالجودة الأصلية وكل مسارات الصوت + القوائم بدقة 1920×1080 | يُدمج في ملف MKV واحد على الجهاز في الخلفية بعد الإيقاف |
| **OSD فقط** | القوائم / دليل البرامج / شريط المعلومات فقط (بدون صورة التلفاز) | ملف `.mov` بلا فقد للمونتاج، مع ملف MKV للتلفاز |

تُحفظ التسجيلات في `/media/hdd/movie/ScreenRecording` (يمكن تغيير المجلد في الإعدادات؛ يُختار القرص الصلب أو USB تلقائيًا، وليس ذاكرة الجهاز).
**لا تُقرأ صورة التلفاز من الشاشة أبدًا** – تُنسخ القناة من بثّ الجهاز نفسه.

## ماذا يفعل أيضًا
- **IPTV / البث** – يسجّل قنوات IPTV أيضًا.
- **المشاهدة على الهاتف والكمبيوتر** – يفتح صفحة صغيرة على شبكتك المنزلية (`http://<box>:9876`): تصفّح كل التسجيلات، نزّلها إلى الهاتف أو الكمبيوتر عبر الواي فاي، أو افتحها مباشرة في **VLC**. داخل شبكة المنزل فقط، للقراءة فقط، بدون تسجيل دخول وبدون رفع.
- **المحتوى المحمي (Netflix/DRM)** – تُسجَّل القناة؛ أما الفيديو المحمي فلا (يُعلمك المسجّل ويتابع العمل).
- **اللغات** – الإنجليزية · العربية (من اليمين إلى اليسار) · السلوفاكية · الألمانية.

## لقطات الشاشة
انظر مجلد [`screenshots/ar/`](screenshots/ar/) (بالعربية) و [`screenshots/en/`](screenshots/en/) (بالإنجليزية).

## تم الاختبار
✅ **Dreambox Two · DreamOS 5.0 · Python 2.7 · aarch64** — تم الاختبار على نظامَي **Titanium AIO** و **Gemini AIO**.

## التثبيت
هذه حزمة **مُجمّعة ومغلقة** (`.deb`, aarch64). ثبّتها يدويًا على الجهاز:

1. انسخ `releases/0.6.6/enigma2-plugin-extensions-screenrecording_0.6.6_arm64.deb` إلى `/tmp` على الجهاز (FTP، المستخدم `root`).
2. اتصل عبر telnet / SSH كـ `root` ونفّذ:
   ```sh
   dpkg -i /tmp/enigma2-plugin-extensions-screenrecording_0.6.6_arm64.deb
   ```
3. أعد تشغيل الواجهة: `systemctl restart enigma2`.
4. تظهر الإضافة في قائمة **الإضافات** الزرقاء وفي **القائمة → الإضافات**.

## الدليل
الأدلة المصورة للإصدار 0.6.6 (بالعربية والإنجليزية والسلوفاكية والألمانية) قيد الإعداد.

## الترخيص
مجاني للاستخدام بصيغته المُجمّعة. انظر [LICENSE](LICENSE). لا يُسمح بفك التجميع أو التعديل أو البيع.

**تصميم Mardo22** · [SetTvBox4U على يوتيوب](https://www.youtube.com/@SetTvBox4U) · settvbox4u@gmail.com

</div>
