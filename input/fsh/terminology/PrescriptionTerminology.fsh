CodeSystem: PrescriptionErrorCS
Id: prescription-error-cs
Title: "Prescription integration error"
Description: "Stable prescription-specific error codes used in OperationOutcome.issue.details.coding."
* insert OriginalCodeSystemDraft(prescription-error-cs)
* #terminology-crosswalk-not-found "Ma'lumotnomada kod moslashuvi topilmadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не найдено соответствие кода в справочнике"
  * ^designation[+].language = #en
  * ^designation[=].value = "Terminology crosswalk not found"
* #reimbursement-eligibility-failed "Bemorda reimbursatsiya huquqi yo'q"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Пациент не имеет права на реимбурсацию"
  * ^designation[+].language = #en
  * ^designation[=].value = "Reimbursement eligibility failed"
* #reimbursement-inn-limit-exceeded "XPN bo'yicha reimbursatsiya limiti oshib ketdi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Превышен лимит реимбурсации по МНН"
  * ^designation[+].language = #en
  * ^designation[=].value = "Reimbursement INN limit exceeded"
* #reimbursement-repeat-too-soon "So'nggi 30 kun ichida ushbu XPN bilan reimbursatsiya retsepti mavjud"
  * ^designation[0].language = #ru
  * ^designation[=].value = "За последние 30 дней уже есть реимбурсационный рецепт с этим МНН"
  * ^designation[+].language = #en
  * ^designation[=].value = "Another reimbursement prescription for this INN exists in the previous 30 days"
* #reimbursement-partial-dispense-forbidden "Reimbursatsiya retsepti bo'yicha qisman berish taqiqlangan"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Частичный отпуск по реимбурсационному рецепту запрещён"
  * ^designation[+].language = #en
  * ^designation[=].value = "Partial reimbursement dispense is forbidden"
* #duration-exceeded "Retsept muddati 90 kundan oshadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Длительность рецепта превышает 90 дней"
  * ^designation[+].language = #en
  * ^designation[=].value = "Prescription duration exceeds 90 days"
* #review-required "Tekshiruvchining tasdig'i talab qilinadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Требуется подтверждение проверяющего"
  * ^designation[+].language = #en
  * ^designation[=].value = "Reviewer approval is required"
* #quantity-exceeds-prescribed "Beriladigan miqdor buyurilgan miqdordan oshadi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Выдаваемое количество превышает назначенное"
  * ^designation[+].language = #en
  * ^designation[=].value = "Dispensed quantity exceeds the prescribed quantity"
* #version-conflict "Resurs versiyalari ziddiyati"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Конфликт версий ресурса"
  * ^designation[+].language = #en
  * ^designation[=].value = "Resource version conflict"

ValueSet: PrescriptionErrorVS
Id: prescription-error-vs
Title: "Prescription integration error"
Description: "Allowed prescription-specific error codes."
* insert IntegrationsValueSet(prescription-error-vs)
* ^status = #draft
* ^experimental = true
* include codes from system PrescriptionErrorCS

CodeSystem: DMEDPrescriptionTypeCS
Id: dmed-prescription-type-cs
Title: "DMED prescription type"
Description: "DMED prescription types."
* insert OriginalCodeSystemDraft(dmed-prescription-type-cs)
* ^language = #en
* #simple "Ordinary"
* #reimbursement "Reimbursement"

ValueSet: DMEDPrescriptionTypeVS
Id: dmed-prescription-type-vs
Title: "DMED prescription type"
Description: "Source prescription types used by DMED."
* insert IntegrationsValueSet(dmed-prescription-type-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDPrescriptionTypeCS

CodeSystem: DMEDPrescriptionStatusCS
Id: dmed-prescription-status-cs
Title: "DMED prescription status"
Description: "DMED prescription statuses. DMED combines prescription, approval and dispensing states in one status."
* insert OriginalCodeSystemDraft(dmed-prescription-status-cs)
* ^language = #en
* #approve "Approved"
  * ^designation.language = #ru
  * ^designation.value = "Подтвержден"
* #awaiting_confirmation "Awaiting confirmation"
  * ^designation.language = #ru
  * ^designation.value = "Ожидает подтверждения"
* #revision "Revision requested"
  * ^designation.language = #ru
  * ^designation.value = "На доработку"
* #created "Not issued"
  * ^designation.language = #ru
  * ^designation.value = "Не выдан"
* #partially_issued "Partially issued"
  * ^designation.language = #ru
  * ^designation.value = "Частично выдан"
* #issued "Issued"
  * ^designation.language = #ru
  * ^designation.value = "Выдан"
* #expired "Expired"
  * ^designation.language = #ru
  * ^designation.value = "Срок истек"
* #canceled "Cancelled"
  * ^designation.language = #ru
  * ^designation.value = "Отменен"
* #not_signed "Not signed"
  * ^designation.language = #ru
  * ^designation.value = "Не подписан"

ValueSet: DMEDPrescriptionStatusVS
Id: dmed-prescription-status-vs
Title: "DMED prescription status"
Description: "Source statuses used by the DMED Prescription workflow."
* insert IntegrationsValueSet(dmed-prescription-status-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDPrescriptionStatusCS

CodeSystem: DMEDPrescriptionRouteAirtableCS
Id: dmed-prescription-route-airtable-cs
Title: "DMED prescription route by airtable_id"
Description: "DMED prescription routes of administration, coded by their DMED `airtable_id`, which is the same on every DMED environment, with the Russian names DMED shows and the Uzbek and English names where DMED has them."
* insert OriginalCodeSystemDraft(dmed-prescription-route-airtable-cs)
* ^language = #ru
* #recyhaMKmgwbuYqSU "Пероральный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Ogʼiz orqali"
  * ^designation[+].language = #en
  * ^designation[=].value = "Oral"
* #recFG57sekPMDR8Ua "Внутримышечный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Mushak ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intramuscular"
* #rec9jUQ8TsRgsFzYY "Окулярный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Koʼzga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Ocular"
* #recxfNjqgndi8WFFa "Внутривенный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Vena ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intravenous"
* #reco6wyVl423QVDwV "Вагинальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Vaginal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Vaginal"
* #recC7owtOJkeQ3DJB "Наружный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Sirtga"
  * ^designation[+].language = #en
  * ^designation[=].value = "External"
* #recq9nsLk6ZDCdiGs "Ректальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Rektal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Rectal"
* #recaRm80qkEAElsnl "Субконъюнктивальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Subkonyunktival"
  * ^designation[+].language = #en
  * ^designation[=].value = "Subconjunctival"
* #recKu4o9O9a1I50sF "Местный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Mahalliy"
  * ^designation[+].language = #en
  * ^designation[=].value = "Topical"
* #rechWv8AB6c2Dyc6e "В переднюю камеру глаза"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Koʼzning oldingi kamerasiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Into the anterior chamber of the eye"
* #recsnbCC4xsZXg2r9 "Ингаляционный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Ingalyatsion yuborish"
  * ^designation[+].language = #en
  * ^designation[=].value = "Inhalational"
* #rec5xPvTDtMv8zQqr "Назальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Nazal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Nasal"
* #recJexrkutFmMwooO "Внутриматочный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Bachadon ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intrauterine"
* #recqVyWn3zV1xgk4I "Ушной"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Quloq uchun"
  * ^designation[+].language = #en
  * ^designation[=].value = "Auricular (or Otic)"
* #reclbeicW3rQifjfe "Инъекционно"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Inyeksiya orqali"
  * ^designation[+].language = #en
  * ^designation[=].value = "Injected"
* #recOIeKkDxOoAnWcg "Подкожный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Teri orasiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Subcutaneous"
* #rec2pct6Z3l0fPLiu "Внутриартериальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Аrteriya ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intra-arterial"
* #recVzfnFAtkZHwh36 "Внутрикожный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Teri ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intradermal"
* #rec9Mm8BlvCIpnxww "Инстилляция"
  * ^designation[0].language = #uz
  * ^designation[=].value = "instilatsiya"
  * ^designation[+].language = #en
  * ^designation[=].value = "instillation"
* #recBlhLE5OlRYdI6P "Конъюнктивальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Konyuktivaga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Conjuctival"
* #rec36Czmcx8CHRGDg "Энтеральный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Enteral"
  * ^designation[+].language = #en
  * ^designation[=].value = "Enteral"
* #reclWojYDLyY0EYWV "Интраназальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Intranasalis"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intranasal"
* #recFZoEAbQXiSEy1e "Внутрисуставный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Boʼgʼim ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intra-articular"
* #rec7u5OEU897k0Fla "Внутриполостное"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Bo'shliq ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intracavitary"
* #recCZs7cVK9YP1XGV "Парентеральный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Parenteral"
  * ^designation[+].language = #en
  * ^designation[=].value = "Parenteral"
* #recXOYVXtAuEtUNj1 "Для регионарной и инфильтрационной анестезии"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Mintaqaviy va infiltratsion behushlik uchun"
  * ^designation[+].language = #en
  * ^designation[=].value = "For regional and infiltration anesthesia"
* #reckZUb98ZlY119cP "Внутрисосудистый"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Qon-tomir ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intravascular"
* #rec4ZIM1r5OKJVaf0 "Интравагинально"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Intravaginal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intravaginally"
* #recpMKOzSjG5I8CWs "Эпидуральный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Epidural"
  * ^designation[+].language = #en
  * ^designation[=].value = "Epidural"
* #recL13tZmyxLIpfaY "Спинальная анестезия"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Orqa miya behushligi"
  * ^designation[+].language = #en
  * ^designation[=].value = "Spinal anesthesia"
* #recVGcLDGihE5Anaj "Эндотрахеально"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Edotraxeal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Endotracheal"
* #recQughR9BPwraddo "Внутрь простаты"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Prostata beziga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intraprostatic"
* #recFhq8ll3kkuoDtP "Трансдермальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Transdermal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Transdermal"
* #reccf6vtsejqOHU5B "Сублингвальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Sublingval"
  * ^designation[+].language = #en
  * ^designation[=].value = "Sublingual"
* #recesAcIpKjVynQPL "Инфильтрация"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Infilьtratsiya"
  * ^designation[+].language = #en
  * ^designation[=].value = "Infiltration"
* #recFmahNnJHAe8GHt "Интравитреальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Intravitreal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intravitreal"
* #reclF1W1TNvIAlAAT "Ввдение в пазухи"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Bo‘shliqlarga kiritish"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intrusion into the sinuses"
* #recYRGKTamchcluGl "Через трахею"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Traxeya orqali yuborish"
  * ^designation[+].language = #en
  * ^designation[=].value = "Transtracheal"
* #recFgiKsZy2DreAix "Подъязычный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Til ostiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Sublingual"
* #rec9gS9wLFRjETHzZ "Интрацервикальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Intratservikal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intracervical"
* #recJ4du5XIospwg52 "Ретробульбарный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Retrobulьbar"
  * ^designation[+].language = #en
  * ^designation[=].value = "Retrobulbar"
* #recyP7zZjT3Fz1jlZ "Суборахноидальное"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Subaraxnoidal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Subarachnoid"
* #recwGueshFmn2P7xR "Глазные и ушные"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Ko'z va quloqga tomizish uchun"
  * ^designation[+].language = #en
  * ^designation[=].value = "Eye and ear"
* #recXSzPBWxiIZqCKe "Глазные"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Ko'z"
  * ^designation[+].language = #en
  * ^designation[=].value = "Ocular"
* #recr1bgvzwum0peWb "Парабульбарное"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Parabulbar"
  * ^designation[+].language = #en
  * ^designation[=].value = "Retrobuldar"
* #reczuiTVjSzgPEJAw "Ингаляционное"
* #receqfbLX3WWMi12A "Капельно"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Tomchilab"
  * ^designation[+].language = #en
  * ^designation[=].value = "Droplet"
* #recQjgGdcxTNd5hGP "Регионарная анестезия"
* #recirBfrs1XZnypOI "Под язычное"
* #rec7kJcI4QYMDgR5d "Интратекальный"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Intratekal"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intrathecal"
* #recW1kiG0QShEgreu "Интратрахеально"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Traxeya ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intratratracheally"
* #rec6ohznrctGXD1xF "Внутрь"
* #recGQACihoahwit9Y "Ректальное"
* #recPSUm2onPwKscJ6 "Внутриглазное"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Ko'z ichiga"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intraocular"
* #recqAxqg8eMcniANV "Интравитральное"
* #rec6J52KlaE6w1ZcU "Парентеральное введение"
* #recUmmmoMcLWZLn16 "Внутривенное введение"
  * ^designation[0].language = #uz
  * ^designation[=].value = "Vena ichiga yuborish"
  * ^designation[+].language = #en
  * ^designation[=].value = "Intravenous administration"

ValueSet: DMEDPrescriptionRouteAirtableVS
Id: dmed-prescription-route-airtable-vs
Title: "DMED prescription route by airtable_id"
Description: "All DMED prescription routes of administration, coded by their DMED `airtable_id`."
* insert IntegrationsValueSet(dmed-prescription-route-airtable-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDPrescriptionRouteAirtableCS

CodeSystem: DMEDAdministrationMethodCS
Id: dmed-administration-method-cs
Title: "DMED administration method"
Description: "Administration methods of a DMED treatment course item, with the Russian names DMED shows. DMED shows the name of parenteral with a typo, corrected here."
* insert OriginalCodeSystemDraft(dmed-administration-method-cs)
* ^language = #ru
* #caudal "Каудально"
* #combined "Комбинированно"
* #endoneural "Эндоневрально"
* #endotracheal "Эндотрахеально (интубационно)"
* #epidural "Эпидурально/перидурально"
* #infiltration "Инфильтрационно"
* #inhalation "Ингаляционно"
* #intradermal "Внутрикожно"
* #intramuscular "Внутримышечно"
* #intravascular "Внутрисосудисто"
* #intravenous "Внутривенно"
* #oral "Перорально"
* #paracervical "Парацервикально"
* #parenteral "Парентерально"
* #perineural "Периневрально"
* #rectal "Ректально"
* #subarachnoid "Субарахноидально"
* #subcutaneous "Подкожно"
* #sublingual "Сублингвально"
* #topical "Аппликационно/поверхностно"
* #transmucosal "Трансбуккально"

ValueSet: DMEDAdministrationMethodVS
Id: dmed-administration-method-vs
Title: "DMED administration method"
Description: "All administration methods of a DMED treatment course item."
* insert IntegrationsValueSet(dmed-administration-method-vs)
* ^status = #draft
* ^experimental = true
* include codes from system DMEDAdministrationMethodCS
