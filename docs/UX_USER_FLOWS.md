# NAFEES — UX va User Flow v0.1
Sana: 2026-12-15. Holat: navigatsiya ma’qullangan; UX joylashtirish agentga topshirilgan; batafsil oqimlar ko‘rib chiqiladigan taklif. Implementatsiya va yangi release scope’ga tasdiq emas.
Asos: Master Technical Specification v1.1, Master Design System v1.1, SOURCE_REVIEW.md va egasining shaxsiy o‘yinlar/kundalik tavsiyalar haqidagi talabi.

## 1. Asosiy qaror
Foydalanuvchi ilovani besh maqsad bilan ochadi: bugungi foyda, tajriba topish, bilim olish, birga rejalash, shaxsiy boshqaruv. Kitob nomlari navigatsiya bo‘lmaydi. Quyidagi besh yo‘nalish mavjud arxitekturaga mos; UZ panel yozuvlari 2026-12-15 kuni egasining “aha” javobi bilan ma’qullangan deb qayd qilindi:
| Pastki panel | Mavjud nom / route | Ichidagi asosiy vazifa | Nega alohida |
|---|---|---|---|
| Bosh sahifa | Home / /home | Bugungi bitta foydali fikr va keyingi amal | Qisqa kundalik kirish |
| Kashf et | Discover / /discover | Mos tajriba, o‘yin va pozalarni topish | Faol tanlash va qidirish |
| Bilim | Learn / /learn | Qisqa, sodda va tekshirilgan ta’lim | Tushunish va o‘rganish |
| Juftlik | Couple / /couple | Sherik bilan ulanish va o‘z o‘yinini tuzish | Ikki kishilik kelishuv va umumiy reja |
| Profil | Profile / /profile | Shaxsiy sozlamalar, saqlanganlar, obuna | Ma’lumot va hisob nazorati |

2026-12-15: egasi “ux taraflama eng mos joyiga” deb joylashtirishni agentga topshirdi. Quyidagi joylashuv shu topshiriq asosidagi UX qarori; funksiyalarni birinchi relizga kiritish tasdig‘i emas.

Cycle Center → Home va Profil orqali alohida ekran. Pozalar → Kashf et ichida katalog. O‘yin yaratish → Juftlik ichida; Kashf etdagi yorliq ham o‘sha konstruktorni ochadi. Bir funksiyaga kirishlar ko‘p bo‘lishi mumkin, lekin uning bitta asosiy egasi va bitta yozuvi bor.

## 2. Bosh sahifa
Tavsiya etilgan tartib: bugungi fikr → bugungi tajriba → qisqa Kashf et kirishlari → o‘qishni davom ettirish → juftlik holati → ixtiyoriy shaxsiy Cycle kirishi.
| Element | Tugma / amal | Ochiladigan joy va holat |
|---|---|---|
| Kun fikri, 1–2 sodda jumla | Batafsil | Bog‘langan Bilim yozuvi; ortga qaytish Home holatini saqlaydi |
| Fikrga mos amaliyot mavjud bo‘lsa | Sinab ko‘rish | Faoliyat preview; tasdiqlangan bog‘lanish bo‘lmasa tugma chiqmaydi |
| Bugungi tajriba, davomiylik bilan | Ko‘rib chiqish | Faoliyat tafsiloti; kartani bosish sessiyani boshlamaydi |
| Kundalik variant kartasi, yoqilgan bo‘lsa | Boshqa variant | Mos variant bilan almashtirish; jarima va majburiyat yo‘q |
| Daily Spin / Mystery Cups | Ochish | Kashf etdagi tegishli tajriba |
| O‘qishni davom ettirish, faqat progress bo‘lsa | Davom ettirish | Aynan o‘sha maqola va saqlangan joy |
| Juftlik kartasi | Taklif qilish / Juftlikni ochish | Ulanmagan yoki ulangan holatiga mos |
| Cycle kartasi, user yoqqan bo‘lsa | Sikl markazini ochish | Maxfiy alohida ekran; umumiy juftlik ko‘rinishida chiqmaydi |

Home butun katalogni ko‘rsatmaydi; to‘liq ro‘yxat tegishli bo‘limda. Bo‘sh progress uchun soxta foiz, tasdiqlanmagan salomatlik ma’lumoti yoki demo profil production ma’lumoti sifatida ko‘rsatilmaydi. Pozalar bo‘yicha kundalik tavsiya ixtiyoriy va neytral ko‘rinadi.

## 3. Kashf et
| Ekran / element | Asosiy tugmalar | Natija |
|---|---|---|
| Kashf et bosh sahifasi | Daily Spin, Mystery Cups, Juftlik kartalari, Pozalar, Mening o‘yinlarim | Alohida katalog/tajriba; faoliyat darhol ishga tushmaydi |
| Faoliyat ro‘yxati | Qidirish, Filtr, Filtrni tozalash | Natijalar; mos variant bo‘lmasa cheklovlarni o‘zi yumshatmaydi |
| Filtr paneli | Mavzu, vaqt, individual/juftlik, qulaylik va jihoz; Qo‘llash | Faqat tegishli kategoriyada mavjud filtrlar; tashxis so‘ralmaydi |
| Faoliyat preview | Saqlash, Taklif qilish; individual yozuvda Boshlash | Mode va ulanishga mos oqim |
| Daily Spin | Aylantirish, Boshqa variant, Tafsilot | Filtrlangan mos to‘plamdan taklif; natija alohida rozilik talabini o‘zgartirmaydi |
| Mystery Cups | Tanlash, Ochish, Tafsilot, Boshqa variant | Ishonchli tavsif; pul tikish, sovrin/yo‘qotish va yashirin to‘lov yo‘q |
| Pozalar katalogi | Filtr, Saqlash, Kartani ochish | Umumiy yozuvning preview’i; sog‘liq holatiga xavfsizlik kafolati bermaydi |
| Poza tafsiloti | Saqlash, Sherikka taklif, Mavzuni tushunish | Umumiy, ochiq bo‘lmagan kontekst va qulaylik eslatmalari; tegishli Bilim yozuvi |

Pozalar katalogining UX maydonlari: nom, neytral vizual, umumiy kontekst, jismoniy talab/jihoz, qulaylik eslatmasi, qachon to‘xtash, manba va ko‘rik holati. Tibbiy moslik teglari mutaxassis ko‘rigisiz qo‘yilmaydi. Kitobdagi 110 yozuv avtomatik import qilinmaydi.
Juftlik kartalari, challenge va oqshom konstruktori mavjud spec’da P1; diagrammada bo‘lishi P0 ga ko‘tarilganini anglatmaydi.

## 4. Bilim
Mavjud sakkiz kategoriya saqlanadi: tayyorgarlik, yaqinlik oldi muloqot/tayyorgarlik mavzulari, pozalar haqida bilim, orgazm va fiziologiya, anatomiya, jinsiy salomatlik, muloqot, miflar va faktlar. Yakuniy kategoriya tarjimalari editorial tekshiruvdan o‘tadi.
| Ekran | Tugmalar | Natija |
|---|---|---|
| Bilim bosh sahifasi | Kategoriya, Saqlanganlar, Davom ettirish | Filtrlangan maqolalar / shaxsiy ro‘yxat |
| Maqolalar ro‘yxati | Maqolani ochish, Saqlash | Qisqa o‘qish; bo‘sh kategoriya uchun soxta kontent yo‘q |
| Maqola tafsiloti | Saqlash, Mavzuga mos tajriba, Orqaga | 3 qisqa xulosa → sodda tushuntirish → zarur ehtiyotkorlik → manba/ko‘rik |
| Ixtiyoriy mini-savol | Javobni tanlash, Tushuntirish | Bitta javob va izoh; sog‘liq testi yoki diagnoz emas |

Maqola va unga bog‘langan tajriba bir-birini takrorlamaydi: biri tushunishga, ikkinchisi tanlov va kelishuvga xizmat qiladi. Zarur xavfsizlik izohi asosiy ko‘rinishda qoladi; manbalar kengaytiriladigan blokda bo‘lishi mumkin. Draft material public ro‘yxatda ko‘rinmaydi.

## 5. Juftlik va o‘yin yaratish
| Holat / ekran | Tugmalar | Natija |
|---|---|---|
| Sherik ulanmagan | Taklif yaratish, Kod kiritish, Hozircha o‘zim | Kod/QR yoki individual foydalanish; hisobdagi maxfiy ma’lumotlar ochilmaydi |
| Taklif preview | Ulashiladigan ma’lumotni ko‘rish, Yuborish, Bekor qilish | Faqat ataylab yuborilgan ulanish taklifi |
| Taklifni qabul qilish | Qabul qilish, Rad etish | Identifikator va ulashish chegarasi tekshirilgach ulanish; jim turish rozilik emas |
| Ulangan dashboard | O‘yin yaratish, Takliflar, Mening o‘yinlarim, Birgalikdagi reja | Har biri bitta vazifa; intim javoblar avtomatik umumiy emas |
| Shaxsiy o‘yinlar | Yangi o‘yin, Tahrirlash, Nusxa olish, O‘chirish | Private draft; nashr etiladigan umumiy katalogga qo‘shilmaydi |
| O‘yin yaratish 1 | Maqsad: suhbat / vaqtni birga o‘tkazish / yaqinlik; Davom etish | Kontent turi va filterlar |
| O‘yin yaratish 2 | Vaqt va istisnolar; Davom etish, Orqaga | Mos, tasdiqlangan shablonlar |
| O‘yin yaratish 3 | Karta qo‘shish, Olib tashlash, Tartiblash | O‘z to‘plamini tuzish; bo‘sh to‘plam bilan keyingi qadam yo‘q |
| O‘yin preview | Qoralama saqlash, Sherikka taklif, Tahrirlash | Sharingdan oldin nom, kartalar va taxminiy vaqt aniq ko‘rinadi |
| Kelgan o‘yin taklifi | Ko‘rib chiqish, Roziman, Bugun emas | Shu versiyaga mustaqil qaror; rad etish sababi majburiy emas |
| Kelishilgan reja | Boshlashga tayyorman, Bekor qilish | Har ikki tomon joriy tayyorligini bildirgach sessiya ochiladi |

Birinchi talqin: foydalanuvchi tekshirilgan shablonlardan o‘z o‘yinini yig‘adi. Erkin matnli kartalar keyingi variant; maxfiy saqlash, moderatsiya va sharing modeli aniqlanmaguncha avtomatik generatsiya qo‘shilmaydi. AI Assistant MVP’dan tashqarida.

O‘yin yaratish uchun sherik ulanishi shart emas, lekin masofadan yuborish va ikki hisobli sessiya uchun ulanish kerak. Bir telefonda ikkita bosish ikki mustaqil shaxs autentifikatsiyasi deb ko‘rsatilmaydi. Bir telefondagi alohida rejim hali ochiq qaror.

## 6. Sessiya UX’i
Alohida, xotirjam ekran: bitta karta, qisqa matn, ixtiyoriy ko‘rsatma/taymer va doim ko‘rinadigan Pauza, O‘tkazish, Yakunlash. Sessiyada pastki panel yashiriladi; navigatsiya orqali bilmasdan davom ettirish bo‘lmaydi. Taymer tugashi rozilik yoki keyingi harakatni avtomatik boshlash emas.
- Taklif → har biri ko‘rib chiqadi → har biri rozilik beradi → har biri tayyor → sessiya.
- Karta almashtirish mumkin, lekin kelishilgan chegaradan tashqariga chiqadigan qo‘shimcha yana ikki tomon tasdig‘ini talab qiladi.
- Pauzani har ikki tomon bosishi mumkin; davom etish har ikkisining tayyorligini talab qiladi.
- Yakunlash/rozilikni qaytarish darhol to‘xtatadi; tasdiqlash modalida ushlab turmaydi.
- Orqaga bosish sessiyani pauza qiladi; Chiqish yoki Qolish aniq ko‘rsatiladi. Background yoki ekran qulfi avtomatik pauza; unlock avtomatik davom ettirmaydi.
- Aloqa uzilganda masofaviy sessiya to‘xtatiladi; qayta ulanish avtomatik rozilik emas. Server yakunlash xabarini yetkazolmagan bo‘lsa, boshqa qurilmada instant to‘xtash kafolatlanmaydi; heartbeat/timeout va majburiy pauza shart.
- Yakunda ixtiyoriy qisqa fikr va saqlash; baho yoki intim javoblar default private. Sherikning javobi avtomatik ochilmaydi.
- Ketma-ket kunlar uchun jazo, jinsiy natija ballari va sheriklarni solishtirish yo‘q.

## 7. User flow diagrammalari
### Kundalik kirish va kontent
```mermaid
flowchart TD
  H["Bosh sahifa"] --> I["Kun fikri"]
  H --> E["Bugungi tajriba"]
  I --> L["Qisqa bilim"]
  L --> D["Bog‘langan tajriba"]
  E --> D
  D --> M{"Individualmi?"}
  M -->|Ha| S["Preview va boshlash"]
  M -->|Juftlik| P["Sherikka taklif"]
```

### Shaxsiy o‘yin yaratish
```mermaid
flowchart TD
  C["Juftlik"] --> N["O‘yin yaratish"]
  N --> F["Maqsad va chegaralar"]
  F --> K["Kartalarni tanlash"]
  K --> V["Rejani ko‘rish"]
  V --> B["Private qoralama"]
  V --> T["Sherikka taklif"]
  T --> U{"Ulanganmi?"}
  U -->|Yo‘q| A["Kod yoki QR orqali ulanish"]
  A --> T
  U -->|Ha| R["Ikki tomon qarori"]
```

### Ikki hisobli sessiya
```mermaid
flowchart TD
  P["Taklif preview"] --> C{"Ikkala tomon rozimi?"}
  C -->|Rad / muddati o‘tdi| X["Sessiya boshlanmaydi"]
  C -->|Ha| R["Joriy tayyorlik"]
  R --> A["Faol sessiya"]
  A --> Q["Pauza"]
  Q --> R
  A --> W["Rozilik qaytarildi"]
  W --> E["Darhol yakun"]
  A --> E
  A --> O["Aloqa uzildi"]
  O --> Q
```

## 8. Profil va Cycle Center
Profil: shaxsiy hisob, saqlanganlar, til, light/dark/system, bildirishnomalar, maxfiylik/xavfsizlik, obuna va hisobni boshqarish. Saqlanganlar → bilim / tajriba / pozalar; shaxsiy o‘yinlarning asosiy joyi Juftlik, bu yerdan ham aynan o‘sha yozuv ochiladi.
Cycle: birinchi kirishda ixtiyoriy setup → kalendar/umumiy ko‘rinish → Hayz qo‘shish → sanalar → Saqlash → tarix. Yozuvni tahrirlash/o‘chirish, butun sikl ma’lumotlarini o‘chirish va bekor qilish yo‘li mavjud. Yetarli ma’lumot bo‘lmasa soxta prognoz chiqmaydi. Kayfiyat va ilg‘or insightlar spec’dagi tegishli bosqichda. Cycle hech qachon sherik roziligi yoki kundalik jinsiy tavsiyani avtomatik belgilamaydi.

## 9. Kirish, obuna va tizim holatlari
Birinchi kirish: til → 18+ tekshiruvi → maxfiylik tanishtiruvi → ro‘yxatdan o‘tish/kirish → individual yoki juftlik niyati → ixtiyoriy qiziqishlar → Home. Juftlikni darhol ulash shart emas; qo‘shimcha salomatlik savollari majburiy emas. Auth ekranlarining texnik metodi mavjud spec va ochiq qarorlarga mos hal qilinadi.
Premium: pulli yozuv oldindan belgilangan → tafsilotning bepul preview’i → tarif/qiymat/to‘lov shartlari → sotib olish yoki Orqaga → muvaffaqiyatda aynan oldingi yozuv. Xaridni tiklash bor. Rad etish, to‘xtatish, ma’lumot o‘chirish va asosiy privacy boshqaruvi paywall ortida qolmaydi. Narxlar va limitlar hali ochiq qaror.

| Holat | Kutiladigan UX |
|---|---|
| Birinchi kirish, o‘qish tarixi yo‘q | Davom ettirish va soxta statistikalar yashiriladi |
| Sherik yo‘q | Private qoralama va individual bilim ochiq; masofaviy sharing uchun ulanish taklifi |
| Taklif kutilmoqda / rad / bekor / muddati o‘tgan | Har biri alohida holat; qayta yuborish faqat ataylab |
| O‘yin tahrirlandi | Yangi versiya; avvalgi rozilik yangi kartalarga ko‘chmaydi |
| Filterga mos kontent yo‘q | Tozalash yoki sozlash; mos bo‘lmagan tavsiya bermaslik |
| Internet yo‘q | Saqlangan kontent bo‘lsa o‘qish; sharing/sessiya uchun ulanish kerakligini ko‘rsatish |
| Kontent qaytarib olingan | Sessiyani boshlashni bloklash; saqlangan nusxa eskirganini ko‘rsatish |
| Bildirishnoma ruxsati yo‘q | Ilova ishlaydi; takroriy majburlovchi so‘rov yo‘q |
| Bildirishnomadan kirish | Unlock/auth so‘ng tegishli taklif; eskirgan bo‘lsa holat ekrani |
| Ulanishni uzish / hisob o‘chirish | Umumiy sessiya va kirishlarni bekor qilish; mustaqil hisoblarni saqlash; saqlash/o‘chirish qoidalarini aniq tushuntirish |

## 10. Ekranlar inventari
Bular ekran turlari; empty/error/loading va tarjimalar alohida sahifa sifatida sanalmaydi. Sheet va to‘liq ekran ko‘rinishi wireframe bosqichida belgilanadi.
| Guruh | Ekranlar |
|---|---|
| Onboarding/Auth | Splash; welcome/til; 18+; privacy; kirish; registratsiya; tiklash; foydalanish/qiziqishlar |
| Home | Dashboard; kun fikri tafsiloti (umumiy bilim yozuvini ochishi mumkin) |
| Kashf et | Hub; katalog; filter; faoliyat tafsiloti; Spin; Cups; pozalar ro‘yxati; poza tafsiloti |
| Bilim | Hub/kategoriyalar; maqolalar; maqola tafsiloti; saqlanganlar; ixtiyoriy mini-savol |
| Juftlik | Ulanmagan; taklif yaratish/kod/QR; qabul qilish; dashboard; takliflar; o‘yinlar; konstruktor qadamlari; preview; chegaralar; ulanishni uzish |
| Sessiya | Tayyorlik; faol karta; pauza; yakun |
| Cycle | Setup; dashboard/kalendar; log qo‘shish/tahrirlash; tarix; ma’lumot boshqaruvi |
| Profil | Profil; til; ko‘rinish; notification; privacy/security; hisob; saqlanganlar |
| Obuna | Tarif/preview; xarid natijasi; tiklash/status |

## 11. Tasdiqlanadigan scope va keyingi ish
| Qaror | Tavsiya | Amaldagi spec bilan munosabat |
|---|---|---|
| Navigatsiya | Besh tab; yuqoridagi UZ nomlar | 2026-12-15: navigatsiya ma’qullandi; release ko‘lami bundan alohida |
| O‘yin konstruktori | Tasdiqlangan kartalardan private o‘yin yig‘ish | Eganing yangi maqsadi; P0 ga kiritish alohida scope qarori |
| Pozalar | Kashf et ichida, ixtiyoriy kundalik yorliq | Yangi katalog/tavsiya ko‘lami; kontent va vizual ko‘rigi zarur |
| Couple Cards / Challenges / oqshom konstruktori | Cards keyingi eng mantiqli kengayish; ko‘p kunlik va murakkab konstruktorni keyin | Hozir P1; avtomatik P0 emas |
| Bir telefonda foydalanish | Avval ikki hisobli rozilik oqimini aniq qilish | Bir telefon rejimi va uning tasdiqlash ma’nosi hali qaror qilinmagan |
| Erkin matn/AI | Keyin alohida loyihalash | AI MVP’dan tashqarida |

Ekranlar tartibi va amallar docs/UX_SCREEN_SPECIFICATIONS.md da batafsillashtirilgan. Keyingi bosqich: matnli spetsifikatsiya → past aniqlikdagi wireframe → ko‘rib chiqish → UI. Yangi funksiyalarning release ustuvorligi implementatsiyadan oldin Master Spec’da alohida kelishiladi. Hozirgi nav/joylashuv ma’qullanishi butun oqim yoki kodlash tasdig‘i emas.
Hozirgi hujjat uchun acceptance: har asosiy vazifa aniq kirish/chiqish joyiga ega; faqat faoliyat preview’i sessiya boshlamaydi; qoralama default private; takroriy funksiyalar bitta yozuvga bog‘lanadi; barcha taklif va xatolik holatlari ko‘rsatiladi; ko‘lamdagi yangi funksiyalar taklif sifatida aniq belgilangan.
