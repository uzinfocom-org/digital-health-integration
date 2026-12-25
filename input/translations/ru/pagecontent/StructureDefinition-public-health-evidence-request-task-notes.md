> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Quick Start {#quick-start}

Для запросов нужен JWT-токен доступа. `[base]` — базовый URL FHIR-сервера, `%7C` кодирует разделитель между системой кодов и значением. См. [доступ к API UZ Core](https://dhp.uz/fhir/core/ru/api-access.html).

```http
GET [base]/Task/[id]
GET [base]/Task/[id]/_history
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&status=requested
```

Создание:

```http
POST [base]/Task
Content-Type: application/fhir+json
```

Отметка о выполнении или отмена: прочитайте запрос, измените `status`, укажите дату в `lastModified`, добавьте `note` или `statusReason` и отправьте обратно:

```http
PUT [base]/Task/[id]
Content-Type: application/fhir+json
If-Match: W/"[versionId]"
```

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html).

### Связанные материалы

- [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-evidence-request-task.html)
