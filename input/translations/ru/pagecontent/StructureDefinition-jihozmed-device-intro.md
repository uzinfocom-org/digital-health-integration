> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

JihozMed Device передаёт одну карточку медицинского оборудования из системы учёта оборудования JihozMed в компонент Supplies DHP, на основе [UZ Core Device](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-device.html). Карточка называет оборудование, классифицирует его, указывает, на балансе какой организации оно числится и какое отделение его использует, и описывает, как оно было приобретено. Она ссылается на организацию-балансодержателя ([Organization](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-organization.html)) в `owner` и на отделение ([Location](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-location.html)) в `location`. Как каждое поле JihozMed сопоставляется с профилем, показано на странице [JihozMed](jihozmed.html).

Оборудование - справочная сущность: прежде чем создавать его, найдите его по инвентарному номеру JihozMed (см. [Поиск существующего Device](#finding)) и обновите найденную карточку, а не создавайте вторую.

### Обязательные элементы и элементы Must Support

Элементы ниже должны присутствовать всегда (обязательные) или поддерживаться, когда данные есть ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они обязательны, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть данные, и обрабатывать его при получении. Это краткое описание для чтения человеком; точные кардинальности, типы и привязки к терминологиям приведены в [формальных представлениях](#profile) ниже.

#### Каждый JihozMed Device обязан содержать

Каждое оборудование имеет инвентарный номер JihozMed с его типом и системой организации-балансодержателя, статус, ровно один код [классификации медицинского оборудования](CodeSystem-device-classification-cs.html) JihozMed в `type` и организацию, на балансе которой оно числится, в `owner`. У базового Device R5 собственных обязательных элементов нет.

#### Каждый JihozMed Device должен поддерживать

- инвентарный номер UzASBO;
- наименование оборудования и наименование, зарегистрированное в UzASBO;
- статус доступности (исправно / неисправно);
- производителя, дату производства, окончание срока службы, серийный номер и модель;
- отделение, в котором установлено оборудование;
- страну компании-производителя и страну производства;
- дату установки и дату окончания гарантии;
- договор закупки и счёт-фактуру, каждый с номером и необязательным файлом;
- цену в узбекских сумах и источник финансирования;
- дату создания карточки в JihozMed.

### Поиск существующего Device {#finding}

Ищите по инвентарному номеру JihozMed, основному идентификатору карточки оборудования; поиск возвращает не более одного оборудования:

```
GET [base]/Device?identifier=https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed%7C10001922
```

Чтобы получить список оборудования организации, ищите по `organization`; чтобы найти оборудование одного вида, ищите по коду классификации в `type`:

```
GET [base]/Device?organization=Organization/[id]
GET [base]/Device?type=https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs%7Cmeq-0003-00006
```

### Построение JSON шаг за шагом

Полный эталонный экземпляр - [пример видеоколоноскопа](Device-example-jihozmed-device-colonoscope.html).

#### Минимальное оборудование

Профиль требует инвентарный номер JihozMed, `status`, один код классификации и `owner`, а каждый ресурс указывает свой профиль в `meta.profile`:

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/jihozmed-device"] },
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  } ],
  "status": "active",
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" }
}
```

`type` содержит самый нижний уровень классификации, выбранный в JihozMed, обычно позицию (`meq-0003-*`); карточка, классифицированная только до раздела или класса, передаёт вместо него код `meq-0002-*` или `meq-0001-*`. Код классификации находится в собственном срезе `type`, поэтому рядом с ним в другом элементе `type` можно передать тип оборудования SNOMED CT.

#### Идентификаторы {#identifier-slices}

Карточка передаёт два идентификатора, каждый со своей системой. UZ Core Device разделяет `identifier` на срезы по `system`, и профиль добавляет к ним два среза:

| Срез | Кардинальность | Система | Поле JihozMed |
| :--- | :--- | :--- | :--- |
| `jihozmed` | 1..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed` | `inventory_number` |
| `uzasbo` | 0..1 | `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo` | `inventory_number_uzasbo` |

Обе системы описаны в NamingSystem [JihozMed](NamingSystem-jihozmed-inventory-number-system.html) и [UzASBO](NamingSystem-uzasbo-inventory-number-system.html). Значение передаётся как текст. Не передавайте срез `uzasbo`, если у карточки нет номера UzASBO; не отправляйте пустое значение.

#### Добавление сведений об оборудовании

Добавьте номер UzASBO, наименования, статус доступности, данные производителя, отделение и страну производителя. Страна производителя передаётся в свойстве UZ Core `manufacturerCountry`, по которому платформа умеет искать:

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/jihozmed-device"] },
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  }, {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo",
    "value": "22122230006286"
  } ],
  "displayName": "Videokolonoskop",
  "status": "active",
  "availabilityStatus": { "coding": [ {
    "system": "http://hl7.org/fhir/device-availability-status",
    "code": "available"
  } ] },
  "manufacturer": "UAB VILTECHMEDA",
  "manufactureDate": "2018-01-01",
  "expirationDate": "2034-03-31T19:00:00Z",
  "serialNumber": "AOP188527",
  "modelNumber": "VC-100",
  "name": [ { "value": "Videokolonoskop VC-100", "type": "user-friendly-name" } ],
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" },
  "location": { "reference": "Location/[id]" },
  "property": [ {
    "type": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/device-property-type-cs",
      "code": "manufacturer-country"
    } ] },
    "valueCodeableConcept": { "coding": [ { "system": "urn:iso:std:iso:3166", "code": "LT" } ] }
  } ]
}
```

В JihozMed есть два неисправных состояния: "Носоз (таъмир-талаб)" (требует ремонта) и "Носоз ёки яроқсиз" (неисправно или непригодно). Оба передаются как `damaged`; формулировка JihozMed передаётся в `availabilityStatus.text`, если получателю нужно их различать.

#### Добавление данных о закупке

Остальные поля JihozMed передаются в расширениях этого руководства. Договор и счёт-фактура - составные расширения с `number` и необязательным `document`; источник финансирования берёт код из набора значений [источников финансирования](ValueSet-funding-source-vs.html), который включает коды источников финансирования UZ Core. JihozMed переводит свои значения источника финансирования в эти коды перед отправкой и не передаёт расширение, если у карточки его нет:

```json
{
  "resourceType": "Device",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/jihozmed-device"] },
  "extension": [ {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-country-of-origin",
    "valueCodeableConcept": { "coding": [ { "system": "urn:iso:std:iso:3166", "code": "LT" } ] }
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-installation-date",
    "valueDateTime": "2018-05-10"
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-contract",
    "extension": [ {
      "url": "number",
      "valueString": "CN-UZMED-2018-889"
    }, {
      "url": "document",
      "valueAttachment": {
        "contentType": "application/pdf",
        "url": "https://example.org/jihozmed/contracts/CN-UZMED-2018-889.pdf"
      }
    } ]
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/device-price",
    "valueMoney": { "value": 7431127, "currency": "UZS" }
  }, {
    "url": "https://dhp.uz/fhir/integrations/StructureDefinition/funding-source",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/financing-source-cs",
      "code": "fnncl-0001-00012"
    } ] }
  } ],
  "identifier": [ {
    "system": "https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed",
    "value": "10001922"
  } ],
  "status": "active",
  "type": [ { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/device-classification-cs",
    "code": "meq-0003-00006"
  } ] } ],
  "owner": { "reference": "Organization/[id]" }
}
```

Цена всегда указывается в узбекских сумах (`UZS`), нулевое значение допустимо. Фото, дата окончания гарантии, счёт-фактура и дата создания карточки передаются так же; все они показаны в [примере](Device-example-jihozmed-device-colonoscope.html).

См. [Быстрый старт](#quick-start).
