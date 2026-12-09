> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Sanitary Laboratory Result Observation - это результат одного показателя, измеренного в пробе воды, воздуха, почвы или пищевых продуктов в санитарной лаборатории ЛИС СЭС, например остаточного хлора или нитратов в питьевой воде. Профиль основан на [UZ Core Observation](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-observation.html). Результат относится к объекту отбора проб, [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html), ссылается на [акт отбора проб](StructureDefinition-sanitary-lab-servicerequest.html) и [пробу](StructureDefinition-sanitary-lab-specimen.html) и входит в [протокол](StructureDefinition-sanitary-lab-diagnosticreport.html) этой пробы. Как четыре профиля связаны между собой, показано на странице [Sanitary Laboratory](sanitary-laboratory.html).

### Обязательные и поддерживаемые (Must Support) элементы данных

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Sanitary Laboratory Result Observation должен содержать

Каждый результат содержит ID результата в ЛИС СЭС (`identifier`), `status`, категорию `laboratory` и категорию вида исследования из [Sanitary research types](ValueSet-sanitary-research-type-vs.html) (пищевые продукты, воздух, почва или вода), показатель (`code`), объект отбора проб (`subject`), акт отбора проб (`basedOn`), пробу (`specimen`), время подтверждения санитарным врачом (`issued`) и лабораторию (`performer`).

#### Каждый Sanitary Laboratory Result Observation должен поддерживать

- статус: `final` после подтверждения санитарным врачом, `amended` после исправления, `entered-in-error` при аннулировании;
- показатель из набора [Sanitary laboratory indicator](ValueSet-sanitary-lab-indicator-vs.html) с наименованием в ЛИС СЭС в `code.text`;
- вещество или продукт, исследуемый в пробе (`focus`), - [UZ Core Substance](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-substance.html) с номером пробы;
- время отбора пробы (`effectiveDateTime`) и лаборанта вторым элементом `performer`;
- результат: Quantity или строку для органолептических результатов (`value[x]`), либо `dataAbsentReason` `not-performed`, если результат отсутствует или недействителен;
- соответствие норме (`interpretation`);
- стандарт метода исследования текстом (`method`);
- норму: `referenceRange.low`, `referenceRange.high` и нормативный документ в `referenceRange.text`.

### Соответствие норме

Сопоставьте `complianceStatus` результата в ЛИС СЭС с `interpretation` по [ConceptMap статуса соответствия](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html):

| `complianceStatus` в ЛИС СЭС | `interpretation` ([v3-ObservationInterpretation](http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation)) |
|---|---|
| `COMPLIANT` | `N` Normal |
| `BELOW` | `L` Low |
| `ABOVE` | `H` High |
| `NON_COMPLIANT` | `A` Abnormal |
| `UNCERTAIN` | `IND` Indeterminate, только для качественного результата, который исследование не смогло классифицировать |
| `UNKNOWN`, `NOT_APPLICABLE` или пусто | интерпретация не передаётся |

### Сборка JSON, шаг за шагом

Полные эталонные экземпляры - [остаточный хлор ниже нормы](Observation-example-sanitary-lab-result-residual-chlorine.html) и [нитраты в пределах нормы](Observation-example-sanitary-lab-result-nitrates.html).

#### Наименьший результат

ID результата передаётся в фиксированной системе [номера результата санитарной лаборатории](NamingSystem-sanitary-lab-result-number-system.html):

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-result-observation"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "R-2026-000247-2" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-indicator-cs",
    "code": "sanind-0001-00070"
  } ] },
  "subject": { "reference": "Location/[id]" },
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "specimen": { "reference": "Specimen/[id]" },
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "valueQuantity": { "value": 12.4, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" }
}
```

#### Результат ниже нормы

Добавьте лаборанта, норму, метод и интерпретацию. Остаточный хлор 0,2 мг/л при норме 0,3-0,5 мг/л имеет `complianceStatus` `BELOW` и передаётся как `L`:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-result-observation"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "R-2026-000247-1" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-indicator-cs",
      "code": "sanind-0001-00413", "display": "Qoldiq xlor"
    } ],
    "text": "Qoldiq xlor"
  },
  "subject": { "reference": "Location/example-sanitary-sampling-point" },
  "basedOn": [ { "reference": "ServiceRequest/example-sanitary-lab-servicerequest" } ],
  "specimen": { "reference": "Specimen/example-sanitary-lab-specimen" },
  "focus": [ { "reference": "Substance/example-sanitary-substance-drinking-water" } ],
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [
    { "reference": "Organization/example-sanitary-ses-laboratory" },
    { "reference": "PractitionerRole/example-sanitary-lab-technician-role" }
  ],
  "valueQuantity": { "value": 0.2, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" },
  "interpretation": [ { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "L"
  } ] } ],
  "method": { "text": "GOST 18190-72" },
  "referenceRange": [ {
    "low": { "value": 0.3, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" },
    "high": { "value": 0.5, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" },
    "text": "O'z DSt 950:2011"
  } ]
}
```

`focus` ссылается на исследуемое вещество - [UZ Core Substance](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-substance.html) с тем же номером пробы, что и у Specimen. Для пищевого продукта в нём также передаются производитель и партия.

Органолептический результат, например запах или цвет, передайте текстом в `valueString`. Если результат отсутствует или недействителен, не передавайте `value[x]` и укажите `dataAbsentReason` `not-performed`.

См. [Быстрый старт](#quick-start).
