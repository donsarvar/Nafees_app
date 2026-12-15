# NAFEES — Project state / yangi chat uchun kirish
Updated: 2026-12-15 (Asia/Tashkent).
Repository: donsarvar/Nafees_app. Product owner: Sarvarbek.

## Shu suhbatning yakuniy checkpoint'i
- Hozirgi bosqich: **kitob matnlari tahlili bajarilgan, UX v0.1 taklifi tayyor, egasining ko‘rib chiqishi kutilmoqda**.
- Egasining oxirgi so‘rovi: ishni yangi chatda shu nuqtadan davom ettirish uchun xulosa va holatni saqlash. Bu so‘rov UX yoki yangi MVP funksiyalari tasdiqlandi degani emas.
- Taklif qilingan pastki panel: **Bosh sahifa → Kashf et → Bilim → Juftlik → Profil**. Cycle alohida; Pozalar Kashf et ichida; o‘yin yaratish Juftlik ichida.
- O‘yin oqimi: maqsad/vaqt/chegaralar → tasdiqlangan kartalarni tanlash → preview → private qoralama yoki sherikka taklif → mustaqil rozilik/tayyorlik → sessiya → ixtiyoriy yakuniy fikr. Pauza, o‘tkazish va yakunlash bor.
- Keyingi agent UX taklifini qisqa tushuntirib, egasining tuzatishlarini oladi; keyin kelishilgan ekranlar uchun wireframe tayyorlaydi. Kitob tahlili va umumiy arxitekturani boshidan boshlamang. Yetishmayotgan vizual/tibbiy ko‘rikni bajarilgan deb ko‘rsatmang.
- UI va feature kodi ushbu rejalashtirish ishida o‘zgartirilmadi. Flutter build/test bajarilmadi.
- GitHub’dagi ushbu fayl va AGENTS.md saqlanishi qayta o‘qib tekshiriladi. Mahalliy checkout avtomatik yangilangan deb faraz qilmang.

## Yangi chatni boshlash
Yangi chatda ushbu topshiriq yetarli:

> donsarvar/Nafees_app loyihasini davom ettiramiz. GitHub main branchdagi AGENTS.md, docs/PROJECT_STATE.md va docs/UX_USER_FLOWS.md ni o‘qi. Biz UX v0.1 ko‘rib chiqish bosqichida to‘xtaganmiz; avval tayyor taklifni davom ettir, tasdiqlanmagan qarorlarni tasdiqlangan deb olma. Mahalliy checkout eski bo‘lsa GitHub connectoridan joriy hujjatlarni o‘qi.

Asosiy qayd: https://github.com/donsarvar/Nafees_app/blob/main/docs/PROJECT_STATE.md

## Tasdiqlangan yo‘nalish
- 18+ premium relationship/intimacy wellness; birinchi bozor O‘zbekiston; UZ/RU/EN.
- Flutter ilova, mavjud Master Spec v1.1 va Master Design System v1.1 asos.
- Egasi kundalik foyda, er-xotin o‘ziga mos tuzadigan shaxsiy o‘yinlar, ixtiyoriy pozalar tavsiyasi va sodda tildagi ta’limni istaydi.
- Egasi kitoblarni o‘rganish → navigatsiya va ekran/tugma/user flow → ko‘rib chiqish → UI/kod ketma-ketligini belgiladi va shu tahlil ishini boshlashga ruxsat berdi.
- Egasi tahlil va arxitekturani repoda saqlab, yangi chatlar bir asosda ishlashini xohlaydi.

## Bajarilgan ish
- 10 PDFning jami 259 sahifasidagi ajratilgan matn ko‘rib chiqildi; SOURCE_REVIEW.md da sahifa oralig‘i, takror nashrlar, mavzular va qamrov cheklovlari bor.
- SRC-007 matni SRC-006 ning boshlang‘ich qismi bilan ustma-ust; SRC-009/010 katta qismi umumiy, farqlar asosan nashr/reklama.
- docs/CONTENT_EXPERIENCE_ARCHITECTURE.md kontent oqimini belgilaydi.
- docs/UX_USER_FLOWS.md v0.1 besh tab, ekranlar/tugmalar, uch diagramma, consent, o‘yin konstruktori, pozalar katalogi va chekka holatlarni taklif qiladi.
- Root AGENTS.md yangi agentlar o‘qishi kerak bo‘lgan fayllarni ko‘rsatadi.

## Haqiqiy kod holati
Flutter foundation, Home UI, besh tab routing, light/dark/system, til preferences, umumiy komponentlar va dastlabki boshqa ekranlar bor. Discover demo; Learn, Couple, Cycle, Profile to‘liq mahsulot oqimi emas. Auth, production backend, haqiqiy couple consent, o‘yin konstruktori, pozalar katalogi va obuna funksional MVP sifatida tasdiqlanmagan. Test fayli bor; bu UX hujjatlari ishida Flutter build/test ishga tushirilmadi.

## Tasdiqlanmagan qarorlar
- UZ panel yozuvlari: Bosh sahifa / Kashf et / Bilim / Juftlik / Profil.
- Shablon kartalardan private o‘yin konstruktori va pozalar katalogining birinchi release ko‘lami.
- Couple Cards, Challenges va oqshom konstruktori P1 bo‘lib qoladi; P0 ga ko‘tarish egasi bilan alohida kelishiladi.
- Bir telefon rejimi, erkin matnli kartalar va foydalanuvchi kontentining saqlash/sharing qoidalari.
- Tibbiy reviewer, foydalanish huquqlari, yakuniy vizuallar, narx/limitlar va Master Spec §29 dagi qolgan qarorlar.

## Cheklov va noaniqliklar
Ajratilgan matnni o‘qish barcha rasm/diagrammalarni ko‘rish degani emas; to‘liq vizual audit ochiq vazifa. Kontent ilmiy tasdiqlanmagan, mavjud JSONlar Draft. Uy yumushlari/ota-onalik/moliyaviy muloqot mavzulariga bu kitoblarning qamrovi yetarli emas. Kelajakdagi ish uchun alohida manbalar kerak.

Hujjatlar GitHub connectori orqali saqlanmoqda; mahalliy checkout avvalgi commitda qolishi mumkin. Kodlashdan avval local/remote HEADni solishtirish kerak. Bu sessiyada terminal tarmoq/yozish cheklovlari avval kuzatilgan; userga qayta-qayta papka almashtirishni buyurish o‘rniga holatni asbob bilan tekshirish kerak.

## Keyingi aniq qadam
Egasi UX_USER_FLOWS.md dagi navigatsiya va asosiy scope taklifini ko‘rib chiqadi. Qarorlarini bu faylga yozish, tegishli Master Spec bo‘limlari bilan moslashtirish, keyin past aniqlikdagi wireframe va ekran spetsifikatsiyasi. Hozircha UI/kod o‘zgartirilmasin. Review so‘ralishi oldidan konkret taklif tayyor — yana umumiy reja tuzishni boshlamang.
