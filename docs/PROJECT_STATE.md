# NAFEES — Project state / yangi chat uchun kirish
Updated: 2026-12-15 (Asia/Tashkent).
Repository: donsarvar/Nafees_app. Product owner: Sarvarbek.

## Joriy checkpoint
- Hozirgi bosqich: **navigatsiya ma’qullandi; funksiyalarning UX joylashuvi belgilandi; ekranlar spetsifikatsiyasi v0.1 tayyor**.
- 2026-12-15: egasi besh tabli navigatsiya taqdimotiga “aha” deb javob berdi. Bu javob navigatsiyani ma’qullash sifatida qayd qilindi; butun UX, implementatsiya yoki yangi funksiyalarni P0 ga kiritish tasdig‘i sifatida olinmadi.
- Reliz haqidagi aniqlashtirishga egasi “ux taraflama eng mos joyiga” dedi. Bu UX joylashuvini agent hal qilishi uchun yo‘nalish; birinchi/keyingi reliz tanlovi emas. Agent qarori: Pozalar — Kashf et; O‘yin yaratish va Mening o‘yinlarim — Juftlik; Home’da kontekstga mos qisqa kirishlar.
- Panel: **Bosh sahifa → Kashf et → Bilim → Juftlik → Profil**. Cycle Home va Profil orqali alohida ochiladi.
- docs/UX_SCREEN_SPECIFICATIONS.md yangi hujjati besh hub uchun bloklar tartibi, asosiy/ikkilamchi amallar, kirish/qaytish va bo‘sh/xato holatlarini aniqlaydi. Bu matnli ekran spetsifikatsiyasi; chizilgan wireframe yoki tasdiqlangan yakuniy UI emas.
- O‘yin konstruktori va pozalar katalogining UX joylashuvi release scope’ni avtomatik o‘zgartirmaydi. Master Spec §23 dagi P0/P1 ustuvorliklari saqlanadi.
- UX takliflari feature kodi sifatida implementatsiya qilinmadi. Dastlabki ishga tushirish Dart mosligi sabab to‘xtagan: mahalliy Flutter 3.47.4 / Dart 3.13.3, loyiha talabi Dart ^3.14.0.
- 2026-12-15 taxminan 22:44 (Asia/Tashkent): egasi terminalda Flutter upgrade va pub get/run buyruqlarini bajardi. SDK metadata orqali Flutter 3.50.3 / Dart 3.14.3, .dart_tool/package_config.json va build/ios/iphonesimulator/Runner.app mavjudligi tekshirildi.
- iPhone 17 / iOS 26.5 Simulator’da NAFEES Home UZ interfeysi haqiqatan ochilgani AX daraxti va jonli screenshot bilan ko‘rib tasdiqlandi. Bu Home launch/render tekshiruvi; barcha tablar, auth, backend yoki yangi UX funksiyalari ishlaydi degan tasdiq emas. flutter analyze / flutter test bu sessiyada bajarilmadi.
- Tekshiruv: GitHub yo‘riqnomalari va UX hujjatlari, SDK metadata, mahalliy build mavjudligi hamda simulator Home ko‘rinishi. Yuklangan skrinshotlar o‘qilmadi; ko‘rilgan tasvir — Simulator oynasidan olingan jonli screenshot.
- Egasi bajargan build’dan keyingi mahalliy o‘zgarishlar: ios/Flutter/Debug.xcconfig, ios/Flutter/Release.xcconfig, ios/Runner.xcodeproj/project.pbxproj, ios/Runner.xcworkspace/contents.xcworkspacedata, lib/l10n/app_localizations.dart, pubspec.lock; yangi ios/Podfile va ios/Podfile.lock. Ular ushbu checkpoint commit’iga qo‘shilmadi va qaytarilmadi; keyingi kodlashdan oldin diff’ini ko‘rib chiqing.
- Mahalliy main va origin/main 88f89b5 da; tekshirilgan GitHub main 470f030 da va 8 commit oldinda edi. UX checkpoint tekshiruvida lokal ishchi daraxt toza edi; simulator build’dan keyin yuqoridagi generated/native konfiguratsiya o‘zgarishlari bor. Hujjatlar connector orqali yangilanadi; mahalliy checkout sinxronlangan deb aytmang.

## Yangi chatni boshlash
> donsarvar/Nafees_app GitHub main’dagi AGENTS.md, docs/PROJECT_STATE.md, docs/UX_USER_FLOWS.md va docs/UX_SCREEN_SPECIFICATIONS.md ni o‘qi. Navigatsiya ma’qullangan, UX joylashuvi belgilangan. Navbatdagi ish — ekran spetsifikatsiyasidan past aniqlikdagi wireframe tayyorlash va ko‘rib chiqish. Tasdiqlanmagan release scope yoki yakuniy UI’ni tasdiqlangan deb olma.

Asosiy qayd: https://github.com/donsarvar/Nafees_app/blob/main/docs/PROJECT_STATE.md

## Tasdiqlangan yo‘nalish
- 18+ premium relationship/intimacy wellness; birinchi bozor O‘zbekiston; UZ/RU/EN.
- Flutter ilova, mavjud Master Spec v1.1 va Master Design System v1.1 asos.
- Egasi kundalik foyda, er-xotin o‘ziga mos tuzadigan shaxsiy o‘yinlar, ixtiyoriy pozalar tavsiyasi va sodda tildagi ta’limni istaydi.
- Egasi kitoblarni o‘rganish → navigatsiya va ekran/tugma/user flow → ko‘rib chiqish → UI/kod ketma-ketligini belgiladi va shu tahlil ishini boshlashga ruxsat berdi.
- Egasi tahlil va arxitekturani repoda saqlab, yangi chatlar bir asosda ishlashini xohlaydi.
- 2026-12-15: Bosh sahifa / Kashf et / Bilim / Juftlik / Profil navigatsiyasi ma’qullandi. UX joylashtirish agentga topshirildi; release ko‘lami hali alohida ochiq.

## Bajarilgan ish
- 10 PDFning jami 259 sahifasidagi ajratilgan matn ko‘rib chiqildi; SOURCE_REVIEW.md da sahifa oralig‘i, takror nashrlar, mavzular va qamrov cheklovlari bor.
- SRC-007 matni SRC-006 ning boshlang‘ich qismi bilan ustma-ust; SRC-009/010 katta qismi umumiy, farqlar asosan nashr/reklama.
- docs/CONTENT_EXPERIENCE_ARCHITECTURE.md kontent oqimini belgilaydi.
- docs/UX_USER_FLOWS.md v0.1 besh tab, ekranlar/tugmalar, uch diagramma, consent, o‘yin konstruktori, pozalar katalogi va chekka holatlarni taklif qiladi.
- Root AGENTS.md yangi agentlar o‘qishi kerak bo‘lgan fayllarni ko‘rsatadi.

## Haqiqiy kod holati
Flutter foundation, Home UI, besh tab routing, light/dark/system, til preferences, umumiy komponentlar va dastlabki boshqa ekranlar bor. Discover demo; Learn, Couple, Cycle, Profile to‘liq mahsulot oqimi emas. Auth, production backend, haqiqiy couple consent, o‘yin konstruktori, pozalar katalogi va obuna funksional MVP sifatida tasdiqlanmagan. Test fayli bor. 2026-12-15 kuni egasi SDK’ni yangilagach iOS simulator build va Home ishga tushishi kuzatildi; avtomatlashtirilgan testlar bajarilmadi.

## Tasdiqlanmagan qarorlar
- Shablon kartalardan private o‘yin konstruktori va pozalar katalogining birinchi release ko‘lami.
- Couple Cards, Challenges va oqshom konstruktori P1 bo‘lib qoladi; P0 ga ko‘tarish egasi bilan alohida kelishiladi.
- Bir telefon rejimi, erkin matnli kartalar va foydalanuvchi kontentining saqlash/sharing qoidalari.
- Tibbiy reviewer, foydalanish huquqlari, yakuniy vizuallar, narx/limitlar va Master Spec §29 dagi qolgan qarorlar.

## Cheklov va noaniqliklar
Ajratilgan matnni o‘qish barcha rasm/diagrammalarni ko‘rish degani emas; to‘liq vizual audit ochiq vazifa. Kontent ilmiy tasdiqlanmagan, mavjud JSONlar Draft. Uy yumushlari/ota-onalik/moliyaviy muloqot mavzulariga bu kitoblarning qamrovi yetarli emas. Kelajakdagi ish uchun alohida manbalar kerak.

Hujjatlar GitHub connectori orqali saqlanmoqda; mahalliy checkout avvalgi commitda qolishi mumkin. Kodlashdan avval local/remote HEADni solishtirish kerak. Bu sessiyada terminal tarmoq/yozish cheklovlari avval kuzatilgan; userga qayta-qayta papka almashtirishni buyurish o‘rniga holatni asbob bilan tekshirish kerak.

## Keyingi aniq qadam
docs/UX_SCREEN_SPECIFICATIONS.md asosida avval Home, Kashf et va Juftlik uchun past aniqlikdagi wireframe tayyorlash; yangi funksiyalarni UX’da ko‘rsatish release tasdig‘i emasligini saqlash. So‘ng Bilim va Profil, keyin tafsilotlar va sessiya ekranlari. Egasi joylashtirishni agentga topshirgan — shu savolni yana qaytarmang. Scope’ni implementatsiyadan oldin Master Spec bilan kelishish zarur; hozir UX ishini davom ettirish mumkin. Kitob tahlili va arxitekturani boshidan boshlamang.
