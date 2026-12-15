# NAFEES — Editorial & Content Knowledge Base

Ushbu papka **NAFEES** (*THE ART OF CONNECTION — Learn. Discover. Connect.*) mobil ilovasi uchun o‘rganilgan kitoblar, ilmiy maqolalar va qo‘llanmalar asosida shakllantiriladigan doimiy kontent hamda bilim bazasi hisoblanadi.

## Fayllar tuzilmasi

| Fayl | Vazifasi |
|---|---|
| `README.md` | Tahririy qoidalar, ish jarayoni (workflow), tipografiya standartlari va fayllar xaritasi |
| `CONTENT_KNOWLEDGE_BASE.md` | O‘rganilgan har bir manbaning chuqur tahlili, ilmiy sintez xulosalari, filtrlangan elementlar, modullar kesimidagi reja va uch tilli (`UZ / RU / EN`) terminlar lug‘ati |
| `learn_articles_drafts.json` | **Learn** moduli (8 ta kategoriya) uchun uch tilda tayyorlangan maqola qoralamalari (Spec §8.2–§8.6, §14.5) |
| `discover_activities_drafts.json` | **Discover & Couple** modullari (*Daily Spin, Mystery Cups, Couple Cards, Challenges, Surprise Night*) uchun interaktiv kontent qoralamalari (Spec §7, §9.5) |
| `daily_insights_drafts.json` | **Home** (*Daily Insights*) va **Cycle Center** (*Cycle Education Notes*) uchun qisqa ta’limiy tavsiyalar (Spec §6.2, §10.8) |

---

## Majburiy tahririy va xavfsizlik qoidalari

1. **Madaniy va axloqiy me’yorlar (Spec §1.4, §19.2):**
   - Auditoriya: **18+**, birinchi bozor — **O‘zbekiston**, keyingi bozorlar — xalqaro.
   - Ohang: nafis (*elegant, discreet, warm, respectful*), ochiq lekin odobli, ilmiy-tibbiy asoslangan.
   - Pornografik, vulgar, qo‘pol jargon, kamsituvchi stereotip yoki majburlovchi mazmunga yo‘l qo‘yilmaydi.
   - Ilova faqat turmush qurganlar bilan cheklanmagan (Spec §1.4), shu bois matnlarda neytral va hurmatli **juftlik / sherik** (*партнёр / partner*) atamalari qo‘llanadi.

2. **Mualliflik huquqi va original sintez:**
   - Hech bir kitob yoki PDF matni so‘zma-so‘z ko‘chirilmaydi.
   - Manbadagi amaliy va ilmiy g‘oyalar zamonaviy seksologiya, fiziologiya hamda psixologiya dalillari bilan boyitilib, NAFEES uslubida noldan yoziladi.
   - Manbalar `references` maydonida qayd etiladi; norasmiy manbalardagi da’volar ilmiy-tibbiy adabiyotlar asosida tekshiriladi va qayta ishlanadi.

3. **Tibbiy xavfsizlik va tasdiqlash bosqichi (Spec §8.5, §10.8, §17.3):**
   - Barcha fiziologik, anatomik va salomatlikka oid maqolalar `Draft — Needs Medical Review` statusi bilan saqlanadi.
   - Tibbiy tashxis qo‘yish, davolashni va’da qilish, “100% kafolatlangan natija” berish yoki sikl hisob-kitoblarini kontratsepsiya usuli sifatida taqdim etish qat’iyan man etiladi.

4. **Gamifikatsiya xavfsizligi va Dual Consent (Spec §7.9, §9.5):**
   - Barcha topshiriqlar **ixtiyoriy** va **Skip-safe** (`skip_safe: true`, rad etganlik uchun jazo yo‘q).
   - Ikki kishilik intim yoki teginish bilan bog‘liq tajribalarda `dual_consent_required: true` belgilanadi va rozilik istalgan lahzada qaytarib olinishi mumkinligi eslatiladi.

5. **Tillar va tipografiya (Spec §3.4, §8.6, §19.4):**
   - Har bir kontent birligi uch tilda tayyorlanadi: **O‘zbek (lotin — `uz`)**, **Rus (`ru`)**, **Ingliz (`en`)**.
   - `Manrope` va `Cormorant Garamond` shriftlari gliflari bilan to‘liq moslik uchun o‘zbekcha lotin matnlarida:
     - `o‘` va `g‘` harflarida **`‘`** (`U+2018` — chap yakka tirnoq);
     - tutuq belgisi va qo‘shimcha ajratkichlarda **`’`** (`U+2019` — o‘ng yakka tirnoq, masalan: `ma’lumot`, `san’at`, `e’tibor`, `me’yor`) ishlatiladi.
