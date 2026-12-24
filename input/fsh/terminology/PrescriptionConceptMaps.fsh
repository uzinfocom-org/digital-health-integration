Instance: dmed-prescription-type-to-medication-request-category
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED prescription type to MedicationRequest category"
Description: "Maps the DMED prescription type to `MedicationRequest.category`. Every DMED prescription is outpatient; a reimbursement prescription also gets the UZ Core reimbursable order code. An ordinary prescription is the one without that code."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-prescription-type-to-medication-request-category"
* name = "DMEDPrescriptionTypeToMedicationRequestCategory"
* status = #active
* experimental = false
* sourceScopeCanonical = Canonical(DMEDPrescriptionTypeVS)
* targetScopeCanonical = $medicationrequest-admin-location-vs
* group[+].source = Canonical(DMEDPrescriptionTypeCS)
* group[=].target = $medicationrequest-admin-location
* group[=].element[+].code = #simple
* group[=].element[=].target[+].code = #outpatient
* group[=].element[=].target[=].display = "Outpatient"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[+].code = #reimbursement
* group[=].element[=].target[+].code = #outpatient
* group[=].element[=].target[=].display = "Outpatient"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[+].source = Canonical(DMEDPrescriptionTypeCS)
* group[=].target = $medication-request-order-type-cs
* group[=].element[+].code = #reimbursement
* group[=].element[=].target[+].code = #rembr-0001-00001
* group[=].element[=].target[=].display = "Reimburseable Order"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-prescription-status-to-medication-request-status
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED prescription status to MedicationRequest status"
Description: "Maps DMED workflow statuses to the closest FHIR MedicationRequest clinical status. DMED sends a prescription to DHP only once it is signed, so not signed is not mapped."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-prescription-status-to-medication-request-status"
* name = "DMEDPrescriptionStatusToMedicationRequestStatus"
* status = #active
* experimental = false
* sourceScopeCanonical = Canonical(DMEDPrescriptionStatusVS)
* group.source = Canonical(DMEDPrescriptionStatusCS)
* group.target = $medicationrequest-status
* group.element[+].code = #awaiting_confirmation
* group.element[=].target[+].code = #active
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #approve
* group.element[=].target[+].code = #active
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #revision
* group.element[=].target[+].code = #on-hold
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #created
* group.element[=].target[+].code = #active
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #partially_issued
* group.element[=].target[+].code = #active
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #issued
* group.element[=].target[+].code = #completed
* group.element[=].target[=].relationship = #equivalent
* group.element[+].code = #expired
* group.element[=].target[+].code = #ended
* group.element[=].target[=].relationship = #related-to
* group.element[+].code = #canceled
* group.element[=].target[+].code = #cancelled
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[=].target[=].comment = "Manual cancellation by a doctor, director or pharmacist, recorded with a cancellation reason."
* group.element[=].target[+].code = #ended
* group.element[=].target[=].relationship = #source-is-broader-than-target
* group.element[=].target[=].comment = "Cancellation by DMED when the prescription expired: no cancellation reason, author or cancellation time. The prescription expired rather than being cancelled."

Instance: dmed-prescription-route-to-fhir-route
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED prescription route to FHIR route"
Description: "Maps the DMED route, by its DMED `airtable_id`, to `dosageInstruction.route`: SNOMED CT routes of administration from UZ Core RouteCodeVS, checked against the national route list and the SNOMED CT route hierarchy, and the UZ Core local parenteral route, which SNOMED CT has only as a navigational concept. Инъекционно maps to the parenteral route, as every injection is parenteral. Five DMED values name a method rather than a route (Инстилляция, Капельно, Регионарная анестезия, Для регионарной и инфильтрационной анестезии) or a site without a coded route (Внутриполостное); they have no target, and the prescription carries the DMED code in `dosageInstruction.method` instead of a route."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-prescription-route-to-fhir-route"
* name = "DMEDPrescriptionRouteToFHIRRoute"
* status = #draft
* experimental = false
* sourceScopeCanonical = Canonical(DMEDPrescriptionRouteAirtableVS)
* targetScopeCanonical = $route-code-vs
* group[+].source = Canonical(DMEDPrescriptionRouteAirtableCS)
* group[=].target = $sct
* group[=].element[+].code = #recyhaMKmgwbuYqSU
* group[=].element[=].display = "Пероральный"
* group[=].element[=].target[+].code = #26643006
* group[=].element[=].target[=].display = "Oral route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recFG57sekPMDR8Ua
* group[=].element[=].display = "Внутримышечный"
* group[=].element[=].target[+].code = #78421000
* group[=].element[=].target[=].display = "Intramuscular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec9jUQ8TsRgsFzYY
* group[=].element[=].display = "Окулярный"
* group[=].element[=].target[+].code = #372472002
* group[=].element[=].target[=].display = "Ocular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recxfNjqgndi8WFFa
* group[=].element[=].display = "Внутривенный"
* group[=].element[=].target[+].code = #47625008
* group[=].element[=].target[=].display = "Intravenous route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #reco6wyVl423QVDwV
* group[=].element[=].display = "Вагинальный"
* group[=].element[=].target[+].code = #16857009
* group[=].element[=].target[=].display = "Vaginal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recC7owtOJkeQ3DJB
* group[=].element[=].display = "Наружный"
* group[=].element[=].target[+].code = #6064005
* group[=].element[=].target[=].display = "Topical route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recq9nsLk6ZDCdiGs
* group[=].element[=].display = "Ректальный"
* group[=].element[=].target[+].code = #37161004
* group[=].element[=].target[=].display = "Rectal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recaRm80qkEAElsnl
* group[=].element[=].display = "Субконъюнктивальный"
* group[=].element[=].target[+].code = #372476004
* group[=].element[=].target[=].display = "Subconjunctival route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recKu4o9O9a1I50sF
* group[=].element[=].display = "Местный"
* group[=].element[=].target[+].code = #6064005
* group[=].element[=].target[=].display = "Topical route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rechWv8AB6c2Dyc6e
* group[=].element[=].display = "В переднюю камеру глаза"
* group[=].element[=].target[+].code = #418821007
* group[=].element[=].target[=].display = "Intracameral route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recsnbCC4xsZXg2r9
* group[=].element[=].display = "Ингаляционный"
* group[=].element[=].target[+].code = #447694001
* group[=].element[=].target[=].display = "Respiratory tract route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec5xPvTDtMv8zQqr
* group[=].element[=].display = "Назальный"
* group[=].element[=].target[+].code = #46713006
* group[=].element[=].target[=].display = "Nasal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recJexrkutFmMwooO
* group[=].element[=].display = "Внутриматочный"
* group[=].element[=].target[+].code = #62226000
* group[=].element[=].target[=].display = "Intrauterine route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recqVyWn3zV1xgk4I
* group[=].element[=].display = "Ушной"
* group[=].element[=].target[+].code = #10547007
* group[=].element[=].target[=].display = "Otic route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recOIeKkDxOoAnWcg
* group[=].element[=].display = "Подкожный"
* group[=].element[=].target[+].code = #34206005
* group[=].element[=].target[=].display = "Subcutaneous route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec2pct6Z3l0fPLiu
* group[=].element[=].display = "Внутриартериальный"
* group[=].element[=].target[+].code = #58100008
* group[=].element[=].target[=].display = "Intra-arterial route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recVzfnFAtkZHwh36
* group[=].element[=].display = "Внутрикожный"
* group[=].element[=].target[+].code = #372464004
* group[=].element[=].target[=].display = "Intradermal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recBlhLE5OlRYdI6P
* group[=].element[=].display = "Конъюнктивальный"
* group[=].element[=].target[+].code = #372472002
* group[=].element[=].target[=].display = "Ocular route"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[=].target[=].comment = "Application to the conjunctiva is an ocular route; SNOMED CT has no separate conjunctival route."
* group[=].element[+].code = #rec36Czmcx8CHRGDg
* group[=].element[=].display = "Энтеральный"
* group[=].element[=].target[+].code = #417985001
* group[=].element[=].target[=].display = "Enteral route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #reclWojYDLyY0EYWV
* group[=].element[=].display = "Интраназальный"
* group[=].element[=].target[+].code = #46713006
* group[=].element[=].target[=].display = "Nasal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recFZoEAbQXiSEy1e
* group[=].element[=].display = "Внутрисуставный"
* group[=].element[=].target[+].code = #12130007
* group[=].element[=].target[=].display = "Intra-articular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #reckZUb98ZlY119cP
* group[=].element[=].display = "Внутрисосудистый"
* group[=].element[=].target[+].code = #445755006
* group[=].element[=].target[=].display = "Intravascular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec4ZIM1r5OKJVaf0
* group[=].element[=].display = "Интравагинально"
* group[=].element[=].target[+].code = #16857009
* group[=].element[=].target[=].display = "Vaginal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recpMKOzSjG5I8CWs
* group[=].element[=].display = "Эпидуральный"
* group[=].element[=].target[+].code = #404820008
* group[=].element[=].target[=].display = "Epidural route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recL13tZmyxLIpfaY
* group[=].element[=].display = "Спинальная анестезия"
* group[=].element[=].target[+].code = #72607000
* group[=].element[=].target[=].display = "Intrathecal route"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[=].target[=].comment = "Spinal anaesthesia is given into the intrathecal space."
* group[=].element[+].code = #recVGcLDGihE5Anaj
* group[=].element[=].display = "Эндотрахеально"
* group[=].element[=].target[+].code = #404818005
* group[=].element[=].target[=].display = "Intratracheal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recQughR9BPwraddo
* group[=].element[=].display = "Внутрь простаты"
* group[=].element[=].target[+].code = #419810008
* group[=].element[=].target[=].display = "Intraprostatic route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recFhq8ll3kkuoDtP
* group[=].element[=].display = "Трансдермальный"
* group[=].element[=].target[+].code = #45890007
* group[=].element[=].target[=].display = "Transdermal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #reccf6vtsejqOHU5B
* group[=].element[=].display = "Сублингвальный"
* group[=].element[=].target[+].code = #37839007
* group[=].element[=].target[=].display = "Sublingual route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recesAcIpKjVynQPL
* group[=].element[=].display = "Инфильтрация"
* group[=].element[=].target[+].code = #718329006
* group[=].element[=].target[=].display = "Infiltration route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recFmahNnJHAe8GHt
* group[=].element[=].display = "Интравитреальный"
* group[=].element[=].target[+].code = #418401004
* group[=].element[=].target[=].display = "Intravitreal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #reclF1W1TNvIAlAAT
* group[=].element[=].display = "Ввдение в пазухи"
* group[=].element[=].target[+].code = #419231003
* group[=].element[=].target[=].display = "Intrasinal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recYRGKTamchcluGl
* group[=].element[=].display = "Через трахею"
* group[=].element[=].target[+].code = #404818005
* group[=].element[=].target[=].display = "Intratracheal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recFgiKsZy2DreAix
* group[=].element[=].display = "Подъязычный"
* group[=].element[=].target[+].code = #37839007
* group[=].element[=].target[=].display = "Sublingual route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec9gS9wLFRjETHzZ
* group[=].element[=].display = "Интрацервикальный"
* group[=].element[=].target[+].code = #372462000
* group[=].element[=].target[=].display = "Intracervical route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recJ4du5XIospwg52
* group[=].element[=].display = "Ретробульбарный"
* group[=].element[=].target[+].code = #418321004
* group[=].element[=].target[=].display = "Retrobulbar route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recyP7zZjT3Fz1jlZ
* group[=].element[=].display = "Суборахноидальное"
* group[=].element[=].target[+].code = #72607000
* group[=].element[=].target[=].display = "Intrathecal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[=].target[=].comment = "The subarachnoid space is the intrathecal space."
* group[=].element[+].code = #recwGueshFmn2P7xR
* group[=].element[=].display = "Глазные и ушные"
* group[=].element[=].target[+].code = #372472002
* group[=].element[=].target[=].display = "Ocular route"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[=].comment = "For the eye."
* group[=].element[=].target[+].code = #10547007
* group[=].element[=].target[=].display = "Otic route"
* group[=].element[=].target[=].relationship = #source-is-broader-than-target
* group[=].element[=].target[=].comment = "For the ear."
* group[=].element[+].code = #recXSzPBWxiIZqCKe
* group[=].element[=].display = "Глазные"
* group[=].element[=].target[+].code = #372472002
* group[=].element[=].target[=].display = "Ocular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recr1bgvzwum0peWb
* group[=].element[=].display = "Парабульбарное"
* group[=].element[=].target[+].code = #372472002
* group[=].element[=].target[=].display = "Ocular route"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[=].target[=].comment = "Parabulbar injection is given around the eyeball; SNOMED CT has no parabulbar route."
* group[=].element[+].code = #reczuiTVjSzgPEJAw
* group[=].element[=].display = "Ингаляционное"
* group[=].element[=].target[+].code = #447694001
* group[=].element[=].target[=].display = "Respiratory tract route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recirBfrs1XZnypOI
* group[=].element[=].display = "Под язычное"
* group[=].element[=].target[+].code = #37839007
* group[=].element[=].target[=].display = "Sublingual route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec7kJcI4QYMDgR5d
* group[=].element[=].display = "Интратекальный"
* group[=].element[=].target[+].code = #72607000
* group[=].element[=].target[=].display = "Intrathecal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recW1kiG0QShEgreu
* group[=].element[=].display = "Интратрахеально"
* group[=].element[=].target[+].code = #404818005
* group[=].element[=].target[=].display = "Intratracheal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec6ohznrctGXD1xF
* group[=].element[=].display = "Внутрь"
* group[=].element[=].target[+].code = #26643006
* group[=].element[=].target[=].display = "Oral route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recGQACihoahwit9Y
* group[=].element[=].display = "Ректальное"
* group[=].element[=].target[+].code = #37161004
* group[=].element[=].target[=].display = "Rectal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recPSUm2onPwKscJ6
* group[=].element[=].display = "Внутриглазное"
* group[=].element[=].target[+].code = #372468001
* group[=].element[=].target[=].display = "Intraocular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #recqAxqg8eMcniANV
* group[=].element[=].display = "Интравитральное"
* group[=].element[=].target[+].code = #418401004
* group[=].element[=].target[=].display = "Intravitreal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[=].target[=].comment = "DMED spelling variant of intravitreal."
* group[=].element[+].code = #recUmmmoMcLWZLn16
* group[=].element[=].display = "Внутривенное введение"
* group[=].element[=].target[+].code = #47625008
* group[=].element[=].target[=].display = "Intravenous route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec9Mm8BlvCIpnxww
* group[=].element[=].display = "Инстилляция"
* group[=].element[=].noMap = true
* group[=].element[+].code = #rec7u5OEU897k0Fla
* group[=].element[=].display = "Внутриполостное"
* group[=].element[=].noMap = true
* group[=].element[+].code = #recXOYVXtAuEtUNj1
* group[=].element[=].display = "Для регионарной и инфильтрационной анестезии"
* group[=].element[=].noMap = true
* group[=].element[+].code = #receqfbLX3WWMi12A
* group[=].element[=].display = "Капельно"
* group[=].element[=].noMap = true
* group[=].element[+].code = #recQjgGdcxTNd5hGP
* group[=].element[=].display = "Регионарная анестезия"
* group[=].element[=].noMap = true
* group[+].source = Canonical(DMEDPrescriptionRouteAirtableCS)
* group[=].target = $route-codes-cs
* group[=].element[+].code = #reclbeicW3rQifjfe
* group[=].element[=].display = "Инъекционно"
* group[=].element[=].target[+].code = #pharm-0001-0052
* group[=].element[=].target[=].display = "Parenteral"
* group[=].element[=].target[=].relationship = #source-is-narrower-than-target
* group[=].element[=].target[=].comment = "Every injection is parenteral administration; the injection site is not given."
* group[=].element[+].code = #recCZs7cVK9YP1XGV
* group[=].element[=].display = "Парентеральный"
* group[=].element[=].target[+].code = #pharm-0001-0052
* group[=].element[=].target[=].display = "Parenteral"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rec6J52KlaE6w1ZcU
* group[=].element[=].display = "Парентеральное введение"
* group[=].element[=].target[+].code = #pharm-0001-0052
* group[=].element[=].target[=].display = "Parenteral"
* group[=].element[=].target[=].relationship = #equivalent

Instance: dmed-administration-method-to-fhir-route
InstanceOf: ConceptMap
Usage: #definition
Title: "DMED administration method to FHIR route"
Description: "Maps the DMED treatment course administration method to UZ Core routes of administration, sent in `MedicationAdministration.dosage.route`, while the DMED code goes in `dosage.method`. The DMED list names routes rather than techniques, so the targets are SNOMED CT routes, and `parenteral` maps to the UZ Core local route because SNOMED CT has no parenteral route in its route hierarchy. `subarachnoid` maps to the intrathecal route, which is the same space, and `transmucosal` follows its DMED label Трансбуккально to the buccal route. `combined` and `endoneural` have no route and stay unmapped; for them only the DMED code is sent, in `dosage.method`."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/dmed-administration-method-to-fhir-route"
* name = "DMEDAdministrationMethodToFHIRRoute"
* status = #draft
* experimental = false
* sourceScopeCanonical = Canonical(DMEDAdministrationMethodVS)
* targetScopeCanonical = $route-code-vs
* group[+].source = Canonical(DMEDAdministrationMethodCS)
* group[=].target = $sct
* group[=].element[+].code = #caudal
* group[=].element[=].display = "Каудально"
* group[=].element[=].target[+].code = #417070009
* group[=].element[=].target[=].display = "Caudal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #endotracheal
* group[=].element[=].display = "Эндотрахеально (интубационно)"
* group[=].element[=].target[+].code = #404818005
* group[=].element[=].target[=].display = "Intratracheal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #epidural
* group[=].element[=].display = "Эпидурально/перидурально"
* group[=].element[=].target[+].code = #404820008
* group[=].element[=].target[=].display = "Epidural route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #infiltration
* group[=].element[=].display = "Инфильтрационно"
* group[=].element[=].target[+].code = #718329006
* group[=].element[=].target[=].display = "Infiltration route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #inhalation
* group[=].element[=].display = "Ингаляционно"
* group[=].element[=].target[+].code = #447694001
* group[=].element[=].target[=].display = "Respiratory tract route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #intradermal
* group[=].element[=].display = "Внутрикожно"
* group[=].element[=].target[+].code = #372464004
* group[=].element[=].target[=].display = "Intradermal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #intramuscular
* group[=].element[=].display = "Внутримышечно"
* group[=].element[=].target[+].code = #78421000
* group[=].element[=].target[=].display = "Intramuscular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #intravascular
* group[=].element[=].display = "Внутрисосудисто"
* group[=].element[=].target[+].code = #445755006
* group[=].element[=].target[=].display = "Intravascular route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #intravenous
* group[=].element[=].display = "Внутривенно"
* group[=].element[=].target[+].code = #47625008
* group[=].element[=].target[=].display = "Intravenous route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #oral
* group[=].element[=].display = "Перорально"
* group[=].element[=].target[+].code = #26643006
* group[=].element[=].target[=].display = "Oral route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #paracervical
* group[=].element[=].display = "Парацервикально"
* group[=].element[=].target[+].code = #418851001
* group[=].element[=].target[=].display = "Paracervical route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #perineural
* group[=].element[=].display = "Периневрально"
* group[=].element[=].target[+].code = #372475000
* group[=].element[=].target[=].display = "Perineural route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #rectal
* group[=].element[=].display = "Ректально"
* group[=].element[=].target[+].code = #37161004
* group[=].element[=].target[=].display = "Rectal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #subarachnoid
* group[=].element[=].display = "Субарахноидально"
* group[=].element[=].target[+].code = #72607000
* group[=].element[=].target[=].display = "Intrathecal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #subcutaneous
* group[=].element[=].display = "Подкожно"
* group[=].element[=].target[+].code = #34206005
* group[=].element[=].target[=].display = "Subcutaneous route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #sublingual
* group[=].element[=].display = "Сублингвально"
* group[=].element[=].target[+].code = #37839007
* group[=].element[=].target[=].display = "Sublingual route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #topical
* group[=].element[=].display = "Аппликационно/поверхностно"
* group[=].element[=].target[+].code = #6064005
* group[=].element[=].target[=].display = "Topical route"
* group[=].element[=].target[=].relationship = #equivalent
* group[=].element[+].code = #transmucosal
* group[=].element[=].display = "Трансбуккально"
* group[=].element[=].target[+].code = #54471007
* group[=].element[=].target[=].display = "Buccal route"
* group[=].element[=].target[=].relationship = #equivalent
* group[+].source = Canonical(DMEDAdministrationMethodCS)
* group[=].target = $route-codes-cs
* group[=].element[+].code = #parenteral
* group[=].element[=].display = "Парентерально"
* group[=].element[=].target[+].code = #pharm-0001-0052
* group[=].element[=].target[=].display = "Parenteral"
* group[=].element[=].target[=].relationship = #equivalent
