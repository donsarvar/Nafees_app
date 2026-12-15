# NAFEES — Ekranlar spetsifikatsiyasi v0.1
Sana: 2026-12-15 (Asia/Tashkent). Holat: UX ko‘rib chiqish uchun matnli spetsifikatsiya; chizilgan wireframe, yakuniy UI yoki implementatsiya emas.

## 1. Asos va qaror chegarasi
Manbalar: AGENTS.md; PROJECT_STATE.md; Master Technical Specification v1.1 (§4–12, §23, §29–30); CONTENT_EXPERIENCE_ARCHITECTURE.md; UX_USER_FLOWS.md. Vizual bosqichda Master Design System v1.1 va canonical tokenlar qo‘llanadi; ushbu hujjat rang, shrift yoki yangi design system taklif qilmaydi.

2026-12-15: besh tabli navigatsiyaga egasi “aha” dedi. Joylashuv bo‘yicha keyingi javobi: “ux taraflama eng mos joyiga”. Shunga ko‘ra agent funksiyalarni quyidagicha joylashtirdi. Bu release muddatini tanlash degani emas.

| Funksiya | Asosiy joy | Qo‘shimcha kirish | Sabab / release holati |
|---|---|---|---|
| Pozalar katalogi | Kashf et | Home’dagi ixtiyoriy mos tavsiya; Bilimdagi bog‘langan yozuv | Tayyor variantni topish va ko‘rib chiqish vazifasi; yangi katalog release’i ochiq |
| O‘yin yaratish | Juftlik | Kashf etdagi kichik yorliq | Shaxsiy to‘plam, sherikka taklif va kelishuv bir joyda; yangi konstruktor release’i ochiq |
| Mening o‘yinlarim | Juftlik | Profil saqlanganlaridan aynan shu ro‘yxatga kirish | Shaxsiy qoralama va takliflarni umumiy kontentdan ajratadi |
| Daily Spin / Mystery Cups | Kashf et | Home’dagi ikki tez kirish | Qisqa tayyor tajriba; Master Spec P0 |
| Maqolalar | Bilim | Home’dagi kun fikri yoki tegishli faoliyat havolasi | Tushuntirishning yagona nusxasi; Master Spec P0 |
| Sikl markazi | Alohida modul | Home va Profil | Shaxsiy kuzatuv; juftlik dashboard’iga chiqmaydi; asosiy kuzatuv P0 |

Couple Cards, Challenges va Surprise Night P1 bo‘lib qoladi. Qidiruvning ilg‘or turi, o‘qish tarixi va yangi mini-savollar ham P0 deb qabul qilinmaydi. Quyidagi UX tartibida yangi/P1 bloklarni ko‘rsatish production’da ularni yoqish tasdig‘i emas; chiqarilgan versiyada mavjud bo‘lmagan funksiyaga o‘lik tugma qo‘yilmaydi.

## 2. Umumiy navigatsiya
- Doimiy panel: Bosh sahifa / Kashf et / Bilim / Juftlik / Profil.
- Tab almashtirish har bir tabning scroll va ichki holatini saqlaydi; boshqa tabni ochish sessiyani boshlamaydi.
- Bir katalog yoki shaxsiy o‘yinlar ro‘yxatining turli joylarda alohida nusxasi yaratilmaydi.
- Tafsilotdan Orqaga foydalanuvchini kirgan joyi, avvalgi filtr va scroll holatiga qaytaradi. Masalan, Home → poza tafsiloti → Orqaga → Home.
- Sessiya alohida oqim: panel yashiriladi; to‘xtash va chiqish harakatlari doim ochiq.
- Mobile-first; 360–430 px va katta matn o‘lchamida keyingi vizual bosqichda tekshiriladi. Hozir render tekshiruvi bajarilmagan.
- Quyidagi UZ tugma matnlari ishchi UX copy. RU/EN ekvivalentlari va yakuniy editorial tekshiruv UI bosqichida; mavjud production tarjimalar bu ishda o‘zgartirilmaydi.

## 3. H-01 — Bosh sahifa
Maqsad: bugungi bitta foydali fikr yoki tajribaga tez yetish. Sahifa katalogga aylantirilmaydi.

| Yuqoridan tartib | Blok | Asosiy amal | Shart / keyingi holat |
|---|---|---|---|
| 1 | Ixcham header va mavjud hisob boshqaruvlari | Profilni ochish | Profil tabiga o‘tish; yangi parallel profil oqimi yo‘q |
| 2 | Kun fikri: qisqa matn | Batafsil | Bog‘langan Bilim maqolasi; kontent tasdiqlangan bo‘lishi kerak |
| 3 | Bugungi tajriba: nom, qisqa mazmun, vaqt va mode | Ko‘rib chiqish | Faoliyat preview’i; bosish faoliyatni boshlamaydi |
| 4 | Daily Spin va Mystery Cups tez kirishlari | Har birini ochish | Tegishli Kashf et tajribasi |
| 5 | O‘qishni davom ettirish | Davom ettirish | Faqat haqiqiy progress va tegishli release qo‘llasa; birinchi tashrifda yashirin |
| 6 | Juftlik holati | Taklif qilish yoki Juftlikni ochish | Ulanmagan / ulangan holatiga mos |
| 7 | Ixtiyoriy Sikl markazi kirishi | Sikl markazini ochish | Foydalanuvchi yoqqan bo‘lsa; nozik tafsilot Home’da chiqmaydi |
| 8 | Pastki panel | Tab tanlash | Besh doimiy bo‘lim |

Bugungi tajriba individual yoki juftlik faoliyati bo‘lishi mumkin. Pozalar release’i keyinchalik kiritilsa va user shu tur tavsiyani yoqqan bo‘lsa, mos yozuv shu mavjud tavsiya joyini olishi mumkin; ikkinchi majburiy “kun pozasi” bloki qo‘shilmaydi.

Birlamchi kirish: app ochilishi / Home tabi. Chiqish: preview, maqola yoki tegishli tab. Yuklanish: faqat kerakli blok skeleton’i. Kontent yo‘q: soxta tavsiya va foiz chiqmaydi; Bilim/Kashf etga oddiy kirish saqlanadi. Xato: blok ichida Qayta urinish; boshqa tayyor bloklar ishlaydi.

## 4. D-01 — Kashf et
Maqsad: tayyor tajribani tanlash. Shaxsiy o‘yinlarni boshqarish Juftlikda qoladi.

| Yuqoridan tartib | Blok | Amal | Natija |
|---|---|---|---|
| 1 | Sahifa nomi | — | Joylashuv aniq |
| 2 | Daily Spin / Mystery Cups | Ochish | Tegishli tanlash/aylantirish ekrani |
| 3 | Pozalar katalogi kirishi (release ochiq) | Pozalarni ko‘rish | Ro‘yxat → filtr → tafsilot |
| 4 | Mavjud tasdiqlangan faoliyatlar | Kartani ochish | Preview; mos filtrlar katalog ichida |
| 5 | Ikkilamchi “O‘z o‘yiningizni tuzing” yorlig‘i (release ochiq) | O‘yin yaratish | Juftlikdagi yagona konstruktor |
| 6 | Pastki panel | Tab tanlash | Kashf et faol |

“Mening o‘yinlarim” bu sahifada ikkinchi mustaqil katalog bo‘lmaydi. Couple Cards va Challenges qo‘shimcha relizgacha P0 bosh sahifasini to‘ldirish uchun ishlatilmaydi.

D-02 Faoliyat preview’i: nom → qisqa mazmun → vaqt/mode → ko‘rsatma va muhim qulaylik eslatmasi → asosiy amal. Individual faoliyatda Boshlash; juftlik faoliyatida Sherikka taklif. Ikkilamchi Saqlash va Orqaga. Tanishish sessiyani boshlamaydi.

D-03 Pozalar ro‘yxati: nom va neytral vizualli kartalar; Filtr va Saqlash. D-04 tafsilot: umumiy kontekst, jismoniy talab/jihoz, qulaylik va to‘xtash eslatmasi, manba/ko‘rik holati; Saqlash, Sherikka taklif, Mavzuni tushunish. Mutaxassis ko‘rigisiz tibbiy moslik belgisi qo‘yilmaydi. Vizual kontent ochiq tasvir bo‘lmaydi.

Mos natija yo‘q: “Mos variant topilmadi”; Filtrni sozlash / Tozalash. Chegaralar o‘z-o‘zidan yumshatilmaydi. Server yoki kontent xatosi: Qayta urinish; tasdiqlanmagan zaxira kontent berilmaydi.

## 5. C-01 / C-02 — Juftlik
Maqsad: sherik bilan kelishish va shaxsiy o‘yinlarni bir joydan boshqarish.

| Holat | Yuqoridan bloklar | Asosiy amal | Ikkilamchi amallar |
|---|---|---|---|
| Sherik ulanmagan | Qisqa tushuntirish → ulanish tanlovi → shaxsiy o‘yinlar kirishi (release ochiq) | Taklif yaratish | Kod kiritish; Hozircha o‘zim; O‘yin yaratish |
| Ulanish taklifi kutilmoqda | Taklif holati → bekor qilish → individual foydalanish | Taklifni ko‘rish | Bekor qilish; mustaqil foydalanishni davom ettirish |
| Sherik ulangan | Juftlik holati → javob kutilayotgan/kelgan takliflar → umumiy faoliyatlar → shaxsiy o‘yinlar va yaratish (release ochiq) | Javob kerak bo‘lsa Ko‘rib chiqish; aks holda O‘yin yaratish yoki mavjud faoliyatni tanlash | Mening o‘yinlarim; Chegaralar va sozlamalar |

Bir ekranda barcha tugmalar bir xil kuchda ko‘rsatilmaydi. Faol taklif bo‘lsa unga javob berish birinchi vazifa; yangi o‘yin yaratish ikkilamchiga tushadi. Sherikni ulash private qoralama yaratish uchun majburiy emas.

### C-03 — O‘yin yaratish (release ochiq)
| Qadam | Mazmun | Asosiy amal | Qaytish / chekka holat |
|---|---|---|---|
| 1 | Maqsad: suhbat / birga vaqt / yaqinlik | Davom etish | Orqaga; tanlovsiz keyingi qadam ochilmaydi |
| 2 | Vaqt va istisnolar | Davom etish | Orqaga; mos kartalar bo‘lmasa tanlovni o‘zgartirish taklifi |
| 3 | Tekshirilgan shablon kartalar | Rejani ko‘rish | Qo‘shish / olib tashlash / tartiblash; bo‘sh to‘plam davom etmaydi |
| 4 | Nom, kartalar tartibi va taxminiy umumiy vaqt | Qoralama saqlash | Sherikka taklif; Tahrirlash |

Qoralama default private. Taklif yuborishdan oldin aynan nimalar ulashilishi ko‘rsatiladi. Ulanmagan user taklif bermoqchi bo‘lsa, avval ulanish oqimi; mavjud qoralama saqlanadi. Yuborish avtomatik rozilik emas. Erkin matnli karta va AI bu talqinga qo‘shilmaydi.

C-04 Taklif: preview → Roziman / Bugun emas. Keyingi alohida holat: Boshlashga tayyorman. Ikkala tomonning joriy tayyorligisiz sessiya ochilmaydi. Tahrirlangan o‘yin — yangi versiya; eski rozilik ko‘chirilmaydi. Rad etish sababi talab qilinmaydi.

C-05 Mening o‘yinlarim: shaxsiy to‘plamlar; Yangi o‘yin / Tahrirlash / Nusxa olish / O‘chirish. Bo‘sh holat: qisqa izoh va Yangi o‘yin. Umumiy nashr katalogi yoki intim javoblar avtomatik ochilmaydi.

## 6. L-01 — Bilim
Tartib: sahifa nomi → mavjud sakkiz kategoriya → tasdiqlangan maqolalar → saqlanganlarga kirish. Haqiqiy progress va release qo‘llasa Davom ettirish chiqadi. Asosiy amal Maqolani ochish; ikkilamchi Saqlash. Kategoriya tanlovi ro‘yxatni ochadi va orqaga qaytishda saqlanadi.

L-02 Maqola: sarlavha va o‘qish vaqti → uch qisqa xulosa → sodda tushuntirish → kerakli xavfsizlik izohi → manba va ko‘rik → mavjud bo‘lsa bog‘langan tajriba. Draft maqola public ro‘yxatda chiqmaydi. Yangi mini-savol alohida taklif bo‘lib qoladi. Bo‘sh kategoriya va bekor qilingan maqola uchun tushunarli holat; soxta material bilan to‘ldirilmaydi.

## 7. P-01 — Profil
Tartib: shaxsiy hisob → saqlanganlar → Sikl markazi kirishi → til va ko‘rinish → bildirishnomalar → maxfiylik/xavfsizlik → obuna → yordam va hisob boshqaruvi.

Saqlanganlar — Bilim / tajribalar va release qo‘llasa pozalar. Shaxsiy o‘yinlar uchun Juftlikdagi aynan bir ro‘yxatga havola; ikki alohida ma’lumot to‘plami yaratilmaydi. Obuna holati faqat haqiqiy ma’lumotga tayanadi; narx va limitlar o‘ylab topilmaydi. Hisobni o‘chirish, ma’lumotlarni boshqarish va ulanishni uzish yo‘llari aniq ko‘rinadi.

## 8. Sessiya va tekshiruv mezonlari
Sessiya: bitta faol karta, Pauza / O‘tkazish / Yakunlash. Ortga yoki background — pauza; qaytish avtomatik davom ettirmaydi. Rozilikni qaytarish darhol to‘xtatadi. Tarmoq uzilishi majburiy pauza; masofaviy qurilmaga darhol yetkazish kafolati deb yozilmaydi. To‘liq holatlar UX_USER_FLOWS.md §6 da.

Matnli UX tekshiruvi:
- Har vazifa bitta asosiy joy va aniq kirish/qaytishga ega.
- Home qisqa kirish; to‘liq kataloglar boshqa bo‘limlarda.
- Maqola/preview bosilishi sessiyani boshlamaydi.
- Ulanmagan user individual bilim va private qoralamadan foydalanishi mumkin.
- Loading, bo‘sh, xato va ulanish holatlari kontentni uydirish bilan yashirilmaydi.
- Yangi funksiyalar va P1 imkoniyatlar P0 deb yozilmagan.
- Haqiqiy kod, backend, tibbiy tasdiq yoki render tekshiruvi mavjud deb da’vo qilinmaydi.

Keyingi deliverable: avval H-01, D-01 va C-01/C-02 uchun ko‘rib chiqiladigan past aniqlikdagi wireframe; keyin Bilim, Profil va tafsilot/sessiya ekranlari. Bu hujjat final UI tasdig‘i o‘rnini bosmaydi.
