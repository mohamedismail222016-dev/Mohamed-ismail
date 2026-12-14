# كتالوج الأدوات وملاحظات الرخص

كل الروابط أدناه تذهب إلى مستودعات GitHub الرسمية وملف الرخصة عند الإمكان. الرخص تخص الشيفرة المشار إليها في المستودع؛ لا تعني تلقائياً أن النماذج أو الأوزان أو الإضافات أو ملفات الوسائط لها الرخصة نفسها.

| المجال | الأداة والمصدر والرخصة | كيف تفيدك | الملاحظة الأهم |
|---|---|---|---|
| الأفكار والنصوص المحلية | [Ollama](https://github.com/ollama/ollama) · [MIT](https://github.com/ollama/ollama/blob/main/LICENSE) | تشغيل نموذج لغوي محلي للمساعدة في الأفكار والمسودات | رخصة كل نموذج مستقلة؛ أبقِ وضع السحابة معطلاً واستخدم نموذجاً مرخصاً لاستخدامك. |
| التعليق الصوتي | [Piper](https://github.com/OHF-Voice/piper1-gpl) · [GPL-3.0-or-later](https://github.com/OHF-Voice/piper1-gpl/blob/main/COPYING) | تحويل النص إلى كلام محلياً | اقرأ بطاقة ترخيص الصوت نفسه؛ بعض الأصوات لا تسمح بالاستخدام التجاري. |
| تفريغ الصوت | [Whisper](https://github.com/openai/whisper) · [MIT](https://github.com/openai/whisper/blob/main/LICENSE) | تحويل الكلام إلى نص وتوقيت أولي للترجمة | قد يخطئ أو يهلوس؛ راجع النص. السكربت يتطلب ملف أوزان محلياً كي لا ينزله تلقائياً. |
| تسجيل وتنقية الصوت | [Audacity](https://github.com/audacity/audacity) · [GPLv3](https://github.com/audacity/audacity/blob/master/LICENSE.txt) | تسجيل عدة مسارات وتحرير الصوت وتقليل الضجيج | معظم الملفات GPLv2-or-later مع استثناءات لمكونات طرف ثالث. يجري المستودع تغييرات كبيرة للإصدار 4؛ استخدم إصداراً رسمياً منشوراً بدلاً من بناء فرع التطوير للمبتدئ. |
| إنشاء الصور | [ComfyUI](https://github.com/Comfy-Org/ComfyUI) · [GPL-3.0](https://github.com/Comfy-Org/ComfyUI/blob/master/LICENSE) | تصميم سير عمل محلي للعقد وتوليد الصور | رخصة كل checkpoint/LoRA/إضافة مستقلة؛ تجنب عقد السحابة أو الخدمات المغلقة. |
| إزالة الخلفيات | [rembg](https://github.com/danielgatis/rembg) · [MIT](https://github.com/danielgatis/rembg/blob/main/LICENSE.txt) | إزالة خلفية صورة محلياً | تحقق من ترخيص نموذج الإزالة الذي تستعمله؛ بعض النماذج لها قيود تجارية منفصلة. |
| معالجة الصور | [OpenCV](https://github.com/opencv/opencv) · [Apache-2.0](https://github.com/opencv/opencv/blob/5.x/LICENSE) | قص الصور وتحجيمها ومعالجتها آلياً عبر Python أو C++ | المستودع الإضافي `opencv_contrib` منفصل ويحتاج مراجعة تراخيص وحدات الإضافات عند استخدامها. |
| الصوت والفيديو والترجمة | [FFmpeg](https://github.com/FFmpeg/FFmpeg) · [تفاصيل الرخص](https://github.com/FFmpeg/FFmpeg/blob/master/LICENSE.md) | تحويل ومزج ومعالجة الوسائط وإضافة مسار ترجمة | LGPL-2.1-or-later أساساً؛ أجزاء اختيارية GPL-2-or-later. الترخيص يتغير بحسب خيارات البناء والمكتبات. |
| مونتاج ببايثون | [MoviePy](https://github.com/Zulko/moviepy) · [MIT](https://github.com/Zulko/moviepy/blob/master/LICENCE.txt) | قص ودمج المقاطع وإضافة العناوين والمؤثرات ببايثون | أبطأ من FFmpeg المباشر عادةً؛ استخدم واجهة الإصدار 2.x ولا تخلط أمثلة v1 وv2. |
| إعداد الترجمة | [Subtitle Edit](https://github.com/SubtitleEdit/subtitleedit) · [MIT](https://github.com/SubtitleEdit/subtitleedit/blob/main/LICENSE) | مراجعة الترجمة وتوقيتها وتحويل صيغها وOCR محلي | ميزات الطرف الثالث الاختيارية قد ترسل البيانات لمزود؛ استخدم الوظائف المحلية عند الحاجة للخصوصية. |

## لماذا لا توجد أدوات أخرى في المسار الأساسي؟

لم نضع Demucs في خطوات التشغيل لأنها مؤرشفة بحسب مستودعها. كما لم نضع auto-editor ضمن قائمة الأدوات المعتمدة لأن رخصته الحالية Unlicense وليست من مجموعة MIT/Apache-2.0/GPL التي طلبتها. يمكن تقييم بدائل أخرى لاحقاً بعد فحص نشاط المستودع ورخصة الشيفرة والأوزان كلٍّ على حدة.

## قاعدة الاستخدام

قبل تثبيت أي أداة، افتح رابط GitHub الرسمي ثم راجع ملف `LICENSE` و`README`. قبل الحصول على نموذج أو صوت أو إضافة، راجع رخصته الخاصة ومصدره. لا ترفع التسجيلات أو الأوزان أو المخرجات إلى هذا المستودع.

## تقييم أدوات إضافية لبيئة خفيفة (2026-12-14)

أدوات خفيفة تعمل جيدًا على بيئة محدودة الموارد: ffmpeg-normalize، MoviePy، rembg، DeepFilterNet، وfaster-whisper بدل WhisperX.

ملاحظات وقيود:
- edge-tts: خفيف وصوته العربي جيد، لكنه خدمة Microsoft أونلاين وليس أداة محلية؛ شروط الاستخدام التجاري للنشر غير واضحة، فلا يُستخدم في النشر قبل قرار صريح. للتجربة الداخلية فقط.
- auto-editor: رخصته Unlicense، خارج مجموعة الرخص المعتمدة هنا (MIT / Apache-2.0 / GPL)؛ البديل العملي FFmpeg.
- yt-dlp: يُستخدم على محتوانا الخاص فقط (تنزيل فيديوهات القناة للمعالجة)، لا على محتوى الغير.

أدوات تعتمد على GPU أو ذاكرة كبيرة (WhisperX، pyannote، Demucs، Wav2Lip، Real-ESRGAN، GFPGAN، RIFE): تُثبَّت لكنها بطيئة جدًا أو تفشل على بيئة خفيفة. البدائل الأقرب: faster-whisper بدل WhisperX، وFFmpeg بدل RIFE وReal-ESRGAN. وInochi2D برنامج واجهة رسومية لا يعمل دون شاشة.
