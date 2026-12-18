<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifa JihozMed tizimidagi tibbiy uskuna kartasi FHIR resurslari sifatida qanday ifodalanishini tavsiflaydi.

### Umumiy ma'lumot {#overview}

JihozMed - Sog'liqni saqlash vazirligining tibbiy uskunalar hisobi tizimi. Har bir karta tibbiyot tashkiloti balansidagi bitta uskunani tavsiflaydi: uning inventar raqamlari, nomi, tasnifi, ishlab chiqaruvchisi, holati, undan foydalanadigan bo'lim va u qanday sotib olingani. JihozMed har bir kartani DHP ning Supplies komponentiga quyida havola qilingan profilga, qolgan qismida esa [UZ Core](https://dhp.uz/fhir/core/uz/artifacts.html) profillariga mos Device sifatida yuboradi.

Standart tushuncha mavjud bo'lsa, u to'g'ridan-to'g'ri ishlatiladi: uskuna holati uchun HL7 [`device-status`](https://dhp.uz/fhir/core/uz/ValueSet-device-status-vs.html) va [`device-availability-status`](https://dhp.uz/fhir/core/uz/ValueSet-device-availability-status-vs.html), mamlakatlar uchun ISO 3166 va valyuta uchun ISO 4217. O'zbekistondagi uskunalar hisobiga xos tushunchalar o'zbek, rus va ingliz tillaridagi nomlari bilan lokal kod tizimlaridan foydalanadi: 28.02.2025 dagi uch darajali [tibbiy uskunalar tasnifi](CodeSystem-device-classification-cs.html) va UZ Core moliyalashtirish manbalari kodlari bilan birga [moliyalashtirish manbalari](ValueSet-funding-source-vs.html). Tasnif yonida SNOMED CT uskuna turini yuborish mumkin.

Karta quyidagilarni bog'laydi: [uskuna](#recording-a-device-device)ning o'zi, u o'rnatilgan [bo'lim](#recording-the-department-location) va uni balansida saqlovchi [tashkilot](#supporting-resources).

<div>{% include jihozmed-model-uz.svg %}</div><br clear="all"/>

### Uskunani qayd etish (Device) {#recording-a-device-device}

Uskuna kartasining o'zi. Bitta Device tashkilot balansida turgan vaqt davomida bitta jismoniy uskunani ifodalaydi; karta o'zgarganda JihozMed uni yangilaydi.

Profil: [JihozMedDevice](StructureDefinition-jihozmed-device.html)

Misol: [example-jihozmed-device-colonoscope](Device-example-jihozmed-device-colonoscope.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| JihozMed inventar raqami (`inventory_number`) | [NamingSystem](NamingSystem-jihozmed-inventory-number-system.html) | tizim `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed`, qiymat `10001922` | `identifier` |
| UzASBO inventar raqami (`inventory_number_uzasbo`) | [NamingSystem](NamingSystem-uzasbo-inventory-number-system.html) | tizim `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo`, qiymat `22122230006286` | `identifier` |
| Uskuna nomi (`equipment_name`) | - | `Videokolonoskop` | `displayName` |
| UzASBO da ro'yxatga olingan nom (`equipment_name_uzasbo`) | [DeviceNameTypeVS](https://dhp.uz/fhir/core/uz/ValueSet-device-name-type-vs.html) | `Videokolonoskop VC-100`, tur `user-friendly-name` | `name.value`, `name.type` |
| Karta holati | [DeviceStatusVS](https://dhp.uz/fhir/core/uz/ValueSet-device-status-vs.html) | `active` | `status` |
| Uskuna holati | [DeviceAvailabilityStatusVS](https://dhp.uz/fhir/core/uz/ValueSet-device-availability-status-vs.html) | `device-availability-status#available` | `availabilityStatus` |
| Tasnif (`classification_id`, `section_id`, `paragraph_id`) | [DeviceClassificationVS](ValueSet-device-classification-vs.html) | `device-classification-cs#meq-0003-00006` (Kolonofibroskoplar) | `type[jihozmedClassification]` |
| Uskuna turi | [DeviceTypeVS](https://dhp.uz/fhir/core/uz/ValueSet-device-type-vs.html) | `SNOMED CT#469849008` (Flexible video colonoscope) | `type` |
| Ishlab chiqaruvchi (`manufacturer`) | - | `UAB VILTECHMEDA` | `manufacturer` |
| Ishlab chiqarilgan sana (`manufacture_date`) | - | `2018-01-01` | `manufactureDate` |
| Xizmat muddati tugashi (`expired_at`) | - | `2034-03-31T19:00:00Z` | `expirationDate` |
| Seriya raqami (`serial_number`) | - | `AOP188527` | `serialNumber` |
| Model (`model`) | - | `VC-100` | `modelNumber` |
| Uskunani balansida saqlovchi tashkilot (`organization`) | - | [Organization](#supporting-resources) ga havola | `owner` |
| Bo'lim (`responsible_person_department`) | - | [Location](#recording-the-department-location) ga havola | `location` |
| Ishlab chiqaruvchi kompaniya mamlakati (`manufacturer_country`) | [ISO 3166](https://dhp.uz/fhir/core/uz/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `property[manufacturerCountry].valueCodeableConcept` |
| Ishlab chiqarilgan mamlakat (`manufacture_country`) | [ISO 3166](https://dhp.uz/fhir/core/uz/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `extension[countryOfOrigin]` |
| Fotosurat (`images`) | - | `https://example.org/jihozmed/images/10001922.jpg` dagi JPEG | `extension[devicePhoto]` |
| O'rnatilgan sana (`installation_date`) | - | `2018-05-10` | `extension[installationDate]` |
| Kafolat tugash sanasi (`warranty_period`) | - | `2023-01-01` | `extension[warrantyDate]` |
| Xarid shartnomasi (`contract_number`, `contract_doc`) | - | raqam `CN-UZMED-2018-889`, PDF fayl | `extension[contractInfo]` |
| Hisob-faktura (`invoice`, `invoice_doc`) | - | raqam `INV-VTM-2018-001`, PDF fayl | `extension[invoiceInfo]` |
| Narx (`equipment_price`) | - | `7431127` UZS | `extension[price]` |
| Moliyalashtirish manbasi (`funding_source`) | [FundingSourceVS](ValueSet-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00012` (Grant) | `extension[fundingSource]` |
| Karta yaratilgan sana (`created_at`) | - | `2024-03-01T10:15:00+05:00` | `extension[creationDate]` |

JihozMed inventar raqami, holat, tasnif va balansda saqlovchi tashkilot har doim yuboriladi. Ishlab chiqarilgan sana ixtiyoriy, chunki u JihozMed dagi har bir kartada mavjud emas. Kartada UzASBO raqami, UzASBO dagi nom va moliyalashtirish manbasi bo'lmasa, ular yuborilmaydi.

JihozMed inventar raqami uskunaning asosiy identifikatori, UzASBO inventar raqami esa ikkinchisi; har birining o'z tizimi bor, bo'sh UzASBO raqami yuborilmaydi. Kesimlar [profil sahifasida](StructureDefinition-jihozmed-device.html#identifier-slices) tushuntirilgan.

`type[jihozmedClassification]` JihozMed da tanlangan eng quyi tasnif darajasini, odatda bandni (`meq-0003-*`) o'z ichiga oladi. PET/KT apparatlari `meq-0003-00082` (Pozitron-emission tomograflar (PET)) kodi ostida hisobga olinadi.

JihozMed da ikkita nosoz holat bor: "Nosoz (ta'mir-talab)" va "Nosoz yoki yaroqsiz". Ikkalasi ham `availabilityStatus` da `damaged` sifatida yuboriladi; JihozMed dagi matn `availabilityStatus.text` da uzatiladi.

JihozMed o'zining moliyalashtirish manbasi qiymatlarini yuborishdan oldin [FundingSourceVS](ValueSet-funding-source-vs.html) kodlariga o'tkazadi: mos kod bo'lsa UZ Core moliyalashtirish manbalari kodlariga, UZ Core da yo'q manbalar uchun esa lokal [moliyalashtirish manbalari](CodeSystem-funding-source-cs.html) kodlariga.

JSON [profil sahifasida](StructureDefinition-jihozmed-device.html) bosqichma-bosqich quriladi.

### Bo'limni qayd etish (Location) {#recording-the-department-location}

Uskunadan foydalanadigan bo'lim uskunaning `location` i havola qiladigan Location bo'lib, uni balansda saqlovchi tashkilot boshqaradi. JihozMed bo'limni `responsible_person_department` da matn sifatida saqlaydi, shuning uchun `location` tashkilot bo'limlari DHP da Location sifatida mavjud bo'lgandan keyin yuboriladi.

Profil: [UZCoreLocation](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html)

Misol: [example-jihozmed-endoscopy-department](Location-example-jihozmed-endoscopy-department.html)

| Qayd etiladigan ma'lumot | Ma'lumotnoma | Misol kodi | Qayerda saqlanadi |
| :--- | :--- | :--- | :--- |
| Bo'lim nomi | - | `Endoskopiya bo'limi` | `name` |
| Holat | [LocationStatusVS](https://dhp.uz/fhir/core/uz/ValueSet-location-status-vs.html) | `active` | `status` |
| Aniq joy yoki tur | - | `instance` | `mode` |
| Bo'lim tegishli tashkilot | - | [Organization](#supporting-resources) ga havola | `managingOrganization` |

### Yordamchi resurslar {#supporting-resources}

Yuqoridagi yozuvlar ushbu resurslarga havola qiladi. Har bir havola tegishli UZ Core profili bilan cheklangan.

| Resurs | Qanday havola qilinadi | Misol | Rol |
| :--- | :--- | :--- | :--- |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | Uskunani balansida saqlovchi (`owner`) va bo'limni boshqaruvchi (`Location.managingOrganization`) tashkilot |
