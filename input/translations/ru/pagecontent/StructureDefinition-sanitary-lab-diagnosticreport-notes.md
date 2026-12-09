> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение протокола по серверному id**

```
GET [base]/DiagnosticReport/[id]
```

**Поиск**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]
GET [base]/DiagnosticReport?based-on=ServiceRequest/[id]
GET [base]/DiagnosticReport?subject=Location/[id]&issued=ge2026-12-01
```

**Получение протокола вместе с результатами**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]&_include=DiagnosticReport:result
```

**Создание протокола с результатами** (транзакционный Bundle)

```
POST [base]
```

**Исправление протокола** (передайте исправленный протокол со `status` `amended`)

```
PUT [base]/DiagnosticReport/[id]
If-Match: W/"2"
```

При обновлении укажите в `If-Match` версию, полученную от сервера. Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html).

### Связанные разделы

- [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-diagnostic-report.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html)
- [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html) &middot; [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) &middot; [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html)
- [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html) &middot; [Sanitary research types](ValueSet-sanitary-research-type-vs.html) &middot; [Номер протокола санитарной лаборатории](NamingSystem-sanitary-lab-report-number-system.html) &middot; [Санитарно-эпидемиологические формы](forms-volume-11-sanitary-epidemiology.html)
