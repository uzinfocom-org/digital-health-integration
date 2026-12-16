> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

На этой странице описано, как лабораторная информационная система санитарно-эпидемиологической службы (ЛИС СЭС) передаёт в DHP санитарно-лабораторные исследования: пробы воды, воздуха, почвы и пищевых продуктов, которые сотрудники СЭС отбирают на объекте, показатели, измеренные в каждой пробе, и протокол, который подтверждает санитарный врач.

### Обзор {#overview}

Санитарно-лабораторное исследование относится к месту, а не к человеку. Каждый ресурс указывает в `subject` объект отбора проб - [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html), например потребительский кран водопроводной сети; пациента нет. Организация, ответственная за объект, указывается в `managingOrganization` ресурса Location. ЛИС СЭС передаёт только адрес объекта в `subject.display`; менеджер PHR затем находит или создаёт Location и его организацию и добавляет ссылку в результат и пробу. Руководство добавляет четыре профиля, по одному на каждый шаг. Исходные бумажные формы описаны на странице [11.0 Санитарно-эпидемиологическая служба](forms-volume-11-sanitary-epidemiology.html).

| Шаг | Ресурс | Профиль |
| :--- | :--- | :--- |
| [Составить акт отбора проб](#sampling-act) | ServiceRequest | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) |
| [Отобрать и принять пробы](#samples) | Specimen | [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |
| [Записать результат пробы](#results) | Observation | [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) |
| [Подтвердить протокол](#report) | DiagnosticReport | [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html) |
| [Отклонить пробу](#rejection) | ServiceRequest, Specimen | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |

Участники - это [UZ Core PractitionerRole](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-practitioner-role.html): помощник санитарного врача, отбирающий пробы, лаборант, измеряющий показатели, и санитарный врач, подтверждающий результаты. Лаборатория СЭС - это [UZ Core Organization](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-organization.html).

```mermaid
graph LR
    SR["ServiceRequest<br/>акт отбора проб"]
    SP["Specimen<br/>проба"]
    OBS["Observation<br/>результат пробы,<br/>показатели в component"]
    DR["DiagnosticReport<br/>протокол"]
    LOC["Location<br/>объект отбора проб"]

    SR -->|specimen| SP
    SP -->|request| SR
    OBS -->|basedOn| SR
    OBS -->|specimen| SP
    DR -->|basedOn| SR
    DR -->|specimen| SP
    DR -->|result| OBS
    SR -->|subject| LOC
    SP -->|subject| LOC
    OBS -->|subject| LOC
    DR -->|subject| LOC
```

### Составление акта отбора проб {#sampling-act}

Сотрудник СЭС, отбирающий пробы, составляет акт отбора проб - [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), адресованный лаборатории СЭС. Акт находится в статусе `active`, пока пробы в лаборатории, и переходит в `completed` после подтверждения протокола санитарным врачом.

| Информация | Набор значений или система | Пример | Элемент |
| :--- | :--- | :--- | :--- |
| Номер акта | [NamingSystem](NamingSystem-sanitary-sampling-act-number-system.html) | система `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act`, значение `SA-2026-000247` | `identifier` |
| Лабораторная процедура | SNOMED CT | `108252007` | `category[dhpCategory]` |
| Вид проверки | [Public health inspection types](ValueSet-public-health-inspection-type-vs.html) | `public-health-inspection-type-cs#sanins-0001-00001` (исследование воды) | `category[inspectionType]` |
| Шаблон акта | [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html) | `public-health-sampling-act-template-cs#sanact-0001-00001` (акт отбора проб воды) | `code` |
| Отдел лаборатории | [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) | `public-health-lab-department-cs#sanlab-0001-00001` (санитарно-гигиеническая лаборатория) | `performerType` |
| Вид оплаты | вид оплаты UZ Core | `payment-type-cs#paytype-0001-0001` (бесплатно) | `extension[paymentType]` |
| Время отбора проб | - | `2026-12-01T09:30:00+05:00` | `occurrenceDateTime` |
| Кто отобрал | - | помощник санитарного врача | `requester` |
| Лаборатория и лаборант | - | лаборатория СЭС, затем лаборант, назначенный при приёме | `performer` |
| Причина и основание | текст | «Ichimlik suvi sifatini rejali monitoring qilish» | `reason`, `supportingInfo` |

Пример: [акт отбора проб питьевой воды](ServiceRequest-example-public-health-lab-servicerequest.html).

### Отбор и приём проб {#samples}

Каждая проба - это [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html), указанный в `specimen` акта и ссылающийся на него в `request`. Номер пробы - это QR-код на ёмкости в системе [номера пробы](NamingSystem-sanitary-sample-number-system.html). Наименование пробы в `type` берётся из [Substance names](ValueSet-substance-names-vs.html): вещество SNOMED CT, если оно подходит, иначе национальный код [Substance name](CodeSystem-substance-names-cs.html), с наименованием в ЛИС СЭС в `type.text`. При приёме пробы лаборатория добавляет регистрационный номер в `accessionIdentifier` в системе [регистрационного номера пробы в лаборатории](NamingSystem-sanitary-lab-accession-number-system.html) и время приёма в `receivedTime`.

Пример: [проба питьевой воды](Specimen-example-public-health-lab-specimen.html).

### Запись результата пробы {#results}

Результат одной пробы - это [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), а каждый показатель, измеренный в пробе, - один из его `component`. Показатель в `component.code` берётся из кодовой системы [Public health laboratory indicator](CodeSystem-public-health-lab-indicator-cs.html) с 3 027 показателями ЛИС СЭС на узбекском, русском и английском языках. Вторая категория задаёт вид исследования из [Public health research types](ValueSet-public-health-research-type-vs.html): пищевые продукты, воздух, почва или вода. Результат показателя - это Quantity или строка для органолептических результатов, например запаха или цвета; если результат отсутствует или недействителен, `component.dataAbsentReason` равен `not-performed`. Норма передаётся в `component.referenceRange`, стандарт из норматива ЛИС СЭС («Standartlar») - в `component.referenceRange.text`: в FHIR R5 у component нет `method`.

Статус соответствия каждого показателя в ЛИС СЭС передаётся в `component.interpretation` по [ConceptMap статуса соответствия](ConceptMap-public-health-lab-compliance-status-to-interpretation.html): `COMPLIANT` → `N`, `BELOW` → `L`, `ABOVE` → `H`, `NON_COMPLIANT` → `A`, `UNCERTAIN` → `IND`; для `UNKNOWN` и `NOT_APPLICABLE` интерпретация не передаётся.

Пример: [результат по питьевой воде](Observation-example-public-health-lab-result-drinking-water.html) с остаточным хлором ниже нормы и нитратами в пределах нормы.

### Подтверждение протокола {#report}

Протокол исследования одной пробы - это [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html), который ссылается на результат пробы в `result` и содержит заключение санитарного врача в `conclusion`. Врач указывается в `resultsInterpreter`, а `issued` - время подтверждения. Тип протокола в `code` берётся из [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html): типы протоколов UZ Core для воды, почвы и пищевых продуктов и кодовая система [Public health laboratory report type](CodeSystem-public-health-lab-report-type-cs.html) для воздуха. Передавайте протокол, его результаты и акт отбора проб со статусом `completed` вместе в транзакционном Bundle. Протокол, подтверждённый санитарным врачом, в ЛИС СЭС не исправляется.

Пример: [протокол исследования питьевой воды](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

### Отклонение пробы {#rejection}

Если лаборатория отклоняет пробы при приёме, например потому что проба доставлена в нестерильной ёмкости, акт отбора проб переводится в `revoked` с причиной в `note`, а каждая проба - в `unavailable`. Результаты и протокол не передаются. Если заведующий отделом или санитарный врач отклоняет результат, он возвращается лаборанту внутри ЛИС СЭС, и в DHP ничего не меняется.

Примеры: [отклонённый акт отбора проб](ServiceRequest-example-public-health-lab-servicerequest-revoked.html), [отклонённая проба](Specimen-example-public-health-lab-specimen-rejected.html).

### Идентификаторы {#identifiers}

| Номер | NamingSystem | Элемент |
| :--- | :--- | :--- |
| Номер акта отбора проб | [sanitary-sampling-act](NamingSystem-sanitary-sampling-act-number-system.html) | `ServiceRequest.identifier` |
| Номер пробы (QR-код) | [sanitary-sample](NamingSystem-sanitary-sample-number-system.html) | `Specimen.identifier` |
| Регистрационный номер в лаборатории | [public-health-lab-accession](NamingSystem-sanitary-lab-accession-number-system.html) | `Specimen.accessionIdentifier` |
| ID результата | [public-health-lab-result](NamingSystem-sanitary-lab-result-number-system.html) | `Observation.identifier` |
| Номер протокола | [public-health-lab-report](NamingSystem-sanitary-lab-report-number-system.html) | `DiagnosticReport.identifier` |
