> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Sanitary Laboratory DiagnosticReport - это протокол исследования одной пробы в ЛИС СЭС: он перечисляет результаты по показателям и содержит заключение санитарного врача, подтвердившего их. Профиль основан на [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-diagnostic-report.html). Протокол относится к объекту отбора проб, [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html), и связывает [акт отбора проб](StructureDefinition-sanitary-lab-servicerequest.html), [пробу](StructureDefinition-sanitary-lab-specimen.html) и её [результаты по показателям](StructureDefinition-sanitary-lab-result-observation.html). Как четыре профиля связаны между собой, показано на странице [Sanitary Laboratory](sanitary-laboratory.html).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Sanitary Laboratory DiagnosticReport должен содержать

Каждый протокол содержит номер протокола (`identifier`), акт отбора проб (`basedOn`), `status`, категорию `LAB` и категорию вида исследования из [Sanitary research types](ValueSet-sanitary-research-type-vs.html), тип протокола (`code`), объект отбора проб (`subject`), время подтверждения санитарным врачом (`issued`), лабораторию СЭС (`performer`), санитарного врача (`resultsInterpreter`), пробу (`specimen`) и хотя бы один результат по показателю (`result`).

#### Каждый Sanitary Laboratory DiagnosticReport должен поддерживать

- статус: `final` после подтверждения санитарным врачом, `amended` после исправления, `entered-in-error` при аннулировании;
- тип протокола из [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html) с названием шаблона журнала ЛИС СЭС в `code.text`;
- время отбора пробы (`effectiveDateTime`);
- заключение санитарного врача (`conclusion`).

### Сборка JSON, шаг за шагом

Полный эталонный экземпляр - [протокол исследования питьевой воды](DiagnosticReport-example-sanitary-lab-diagnosticreport.html).

#### Наименьший протокол

Номер протокола передаётся в фиксированной системе [номера протокола санитарной лаборатории](NamingSystem-sanitary-lab-report-number-system.html):

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-diagnosticreport"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "B-2026-000247" } ],
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
    "code": "lab-rep-132"
  } ] },
  "subject": { "reference": "Location/[id]" },
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ],
  "result": [ { "reference": "Observation/[id]" } ]
}
```

Протоколы исследования воды, почвы и пищевых продуктов используют типы протоколов UZ Core; протокол исследования воздуха - кодовую систему [Sanitary laboratory report type](CodeSystem-sanitary-lab-report-type-cs.html).

#### Протокол исследования питьевой воды с заключением

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-diagnosticreport"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "B-2026-000247" } ],
  "basedOn": [ { "reference": "ServiceRequest/example-sanitary-lab-servicerequest" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-132",
      "display": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
    } ],
    "text": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
  },
  "subject": { "reference": "Location/example-sanitary-sampling-point" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/example-sanitary-ses-laboratory" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/example-sanitary-doctor-role" } ],
  "specimen": [ { "reference": "Specimen/example-sanitary-lab-specimen" } ],
  "result": [
    { "reference": "Observation/example-sanitary-lab-result-residual-chlorine" },
    { "reference": "Observation/example-sanitary-lab-result-nitrates" }
  ],
  "conclusion": "Namuna qoldiq xlor bo'yicha O'z DSt 950:2011 talablariga mos emas: qoldiq xlor me'yordan past. Nitratlar me'yor doirasida."
}
```

Передавайте протокол, его результаты и обновлённый акт отбора проб вместе в транзакционном Bundle и установите акт отбора проб в `completed` после подтверждения протокола санитарным врачом.

См. [Быстрый старт](#quick-start).
