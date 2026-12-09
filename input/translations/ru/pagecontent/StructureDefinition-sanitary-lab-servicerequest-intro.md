> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Sanitary Laboratory ServiceRequest - это акт отбора проб ЛИС СЭС: направление в санитарную лабораторию на исследование проб воды, воздуха, почвы или пищевых продуктов, которые сотрудник санитарно-эпидемиологической службы (СЭС) отобрал на одном объекте. Профиль основан на [UZ Core ServiceRequest](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-servicerequest.html). Пациента нет: `subject` - это объект отбора проб, [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html). Пробы передаются как [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html), результат по каждому показателю - как [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html), а утверждённый протокол - как [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html). Исходные формы описаны на странице [Санитарно-эпидемиологические формы](forms-volume-11-sanitary-epidemiology.html). Как четыре профиля связаны между собой, показано на странице [Sanitary Laboratory](sanitary-laboratory.html).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Sanitary Laboratory ServiceRequest должен содержать

Каждый акт отбора проб содержит номер акта (`identifier`), `status`, намерение `order`, категорию «Laboratory procedure» (SNOMED CT `108252007`), шаблон акта (`code`), объект отбора проб (`subject`), дату составления акта (`authoredOn`), сотрудника СЭС, отобравшего пробы (`requester`), лабораторию СЭС (`performer`) и хотя бы одну пробу (`specimen`).

#### Каждый Sanitary Laboratory ServiceRequest должен поддерживать

- статус: `active`, пока пробы находятся в лаборатории, `completed` после подтверждения результатов санитарным врачом, `revoked`, если лаборатория или врач отклонили пробы;
- вид проверки ЛИС СЭС текстом во втором элементе `category`;
- расширение вида оплаты и срочность (`priority`);
- название шаблона акта в `code.concept.text`;
- время отбора проб (`occurrenceDateTime`);
- отдел лаборатории (`performerType`) из набора [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html) и лаборанта, назначенного при приёме пробы, вторым элементом `performer`;
- причину отбора проб (`reason`) и документ-основание (`supportingInfo`), оба текстом;
- особые условия отбора и, для отклонённого акта, причину отклонения (`note`).

### Сборка JSON, шаг за шагом

Полные эталонные экземпляры - [акт отбора проб питьевой воды](ServiceRequest-example-sanitary-lab-servicerequest.html) и [акт, отклонённый лабораторией](ServiceRequest-example-sanitary-lab-servicerequest-revoked.html).

#### Наименьший акт отбора проб

Номер акта передаётся в фиксированной системе [номера акта отбора проб](NamingSystem-sanitary-sampling-act-number-system.html), и каждый ресурс указывает свой профиль в `meta.profile`:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-servicerequest"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "SA-2026-000247" } ],
  "status": "active",
  "intent": "order",
  "category": [ { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] } ],
  "code": { "concept": { "text": "Ichimlik suvidan namuna olish dalolatnomasi" } },
  "subject": { "reference": "Location/[id]" },
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/[id]" },
  "performer": [ { "reference": "Organization/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ]
}
```

Шаблоны актов ЛИС СЭС пока не закодированы, поэтому `code` содержит только название шаблона текстом.

#### Акт отбора проб питьевой воды

Добавьте вид проверки, вид оплаты, время отбора, отдел лаборатории, лаборанта, причину и основание:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-servicerequest"] },
  "language": "uz",
  "extension": [ {
    "url": "https://dhp.uz/fhir/core/StructureDefinition/payment-type",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs",
      "code": "paytype-0001-0001", "display": "Bepul"
    } ] }
  } ],
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "SA-2026-000247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "text": "Rejali nazorat" }
  ],
  "priority": "routine",
  "code": { "concept": { "text": "Ichimlik suvidan namuna olish dalolatnomasi" } },
  "subject": { "reference": "Location/example-sanitary-sampling-point" },
  "occurrenceDateTime": "2026-12-01T09:30:00+05:00",
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/example-sanitary-sampler-role" },
  "performerType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-department-cs",
    "code": "sanlab-0001-00001", "display": "Sanitariya-gigiyena laboratoriyasi"
  } ] },
  "performer": [
    { "reference": "Organization/example-sanitary-ses-laboratory" },
    { "reference": "PractitionerRole/example-sanitary-lab-technician-role" }
  ],
  "reason": [ { "concept": { "text": "Ichimlik suvi sifatini rejali monitoring qilish" } } ],
  "supportingInfo": [ { "concept": { "text": "2026-yil uchun laboratoriya nazorati ish rejasi" } } ],
  "specimen": [ { "reference": "Specimen/example-sanitary-lab-specimen" } ],
  "note": [ { "text": "Namuna kranni 10 daqiqa ochiq qoldirgandan keyin olindi." } ]
}
```

Отдел лаборатории берётся из национальных разделов лабораторий или, для санитарно-гигиенической, радиологической лаборатории и лаборатории особо опасных инфекций, из кодовой системы [Sanitary laboratory department](CodeSystem-sanitary-lab-department-cs.html). Первым в `performer` передайте лабораторию СЭС, а лаборанта добавьте после приёма пробы лабораторией.

#### Отклонённый акт отбора проб

Если лаборатория или санитарный врач отклоняют пробы, установите `status` в `revoked`, укажите причину в `note` и установите `status` каждой пробы в `unavailable`:

```json
{
  "status": "revoked",
  "note": [ { "text": "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." } ]
}
```

См. [Быстрый старт](#quick-start).
