// Version 2 of the DMED cerebrovascular disease early-detection questionnaire (mis-backend 0.630.0,
// in production since 2026-12-22; cerebrovascular_disease_screenings.version = 2). Records with
// version = 1 keep referencing CerebrovascularScreeningQuestionnaire. A separate canonical is used
// because QuestionnaireResponse.questionnaire is sent without a version, so a new version of the
// old canonical could not be told apart from it.
//
// Scoring is done by mis-backend (QuestionnaireVersion::V2, calculateResult) and sent as the total:
// age <30=0, 30-39=1, 40-49=2, 50-59=3, 60+=4; heredity, tobacco-use, stress-frequency and diet
// 0/1/2 in answer order; each yes/no question yes=1, no=0. Max 18. Category: low 0-2,
// medium 3-8, high 9-18 (cerebrovascular-risk-category-v2-cs).
//
// Answer codes: SNOMED CT where it has the same concept (8392000, 1359825002, 1193534004, 226234005,
// checked on tx.fhir.org); local codes where it has none: SNOMED cigarette bands are 1-9/10-19/20-39
// a day against DMED's up to 10 / 11 or more, and there is no concept for heredity before 50 or in two
// or more relatives, occasional stress, or a sometimes unhealthy or unrestricted diet.
Instance: CerebrovascularScreeningQuestionnaireV2
InstanceOf: UZCoreQuestionnaire
Usage: #definition
Title: "Cerebrovascular Disease Screening Questionnaire, version 2"
Description: "Early detection questionnaire for cerebrovascular disease, version 2"
* url = "https://dhp.uz/fhir/integrations/Questionnaire/CerebrovascularScreeningQuestionnaireV2"
// Same program identifier and code as version 1: both versions belong to the same DMED program.
* identifier[0].system = $screening-program-type-id
* identifier[0].value = "mserv-0007-00003"
* name = "CerebrovascularScreeningQuestionnaireV2"
* language = #uz
* status = #active
* useContext[0].code = $usage-context-type#program
* useContext[0].valueCodeableConcept = $integration-area#screening
* publisher = "Ministry of Health of the Republic of Uzbekistan"
* subjectType = #Patient
* title = "Tserebrovaskulyar patologiyani erta aniqlash so'rovnomasi, 2-versiya"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Опросник раннего выявления цереброваскулярной патологии, версия 2"
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Cerebrovascular disease early-detection questionnaire, version 2"
* description = "Tserebrovaskulyar patologiya xavfini baholash so'rovnomasi: yosh, o'nta xavf omili, xavf ballari yig'indisi (0-18) va xavf kategoriyasi. Oldingi shakl bo'yicha javoblar CerebrovascularScreeningQuestionnaire so'rovnomasiga havola qiladi."
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Опросник оценки риска цереброваскулярной патологии: возраст, десять факторов риска, сумма баллов (0-18) и категория риска. Ответы по прежней форме ссылаются на опросник CerebrovascularScreeningQuestionnaire."
  * extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Cerebrovascular disease risk questionnaire: age, ten risk factors, the risk point total (0-18) and the risk category. Responses to the previous form reference CerebrovascularScreeningQuestionnaire."
* code = $screening-code-cs#mserv-0007-00003 "Serebrovaskulyar kasalliklarni erta aniqlash so'rovnomasi"
  * display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Опросник по раннему выявлению цереброваскулярной патологии"
  * display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Early Detection Questionnaire for Cerebrovascular Diseases"

* item[+]
  * linkId = "age"
  * text = "So'rovnoma to'ldirilgan paytdagi bemor yoshi"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Возраст пациента на момент заполнения"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Patient's age at time of completion"
  * type = #integer
  * required = true

* item[+]
  * linkId = "heredity"
  * text = "Qon-qarindoshlaringizda yurak kasalliklari yoki insult bo'lganmi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Были ли у ваших кровных родственников заболевания сердца или инсульт?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Have your blood relatives had heart disease or a stroke?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $cerebrovascular-heredity-cs#none "Yo'q, bo'lmagan"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет, не было"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"
  * answerOption[+].valueCoding = $cerebrovascular-heredity-cs#relative_before_50 "Ha, ota-ona yoki qarindoshlarda 50 yoshgacha"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да, у родителей/родственников в возрасте до 50 лет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes, in parents or relatives before age 50"
  * answerOption[+].valueCoding = $cerebrovascular-heredity-cs#two_or_more_relatives "Ha, ikki va undan ortiq yaqin qarindoshlarda"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да, у двух и более близких родственников"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes, in two or more close relatives"

* item[+]
  * linkId = "diabetes-or-kidney-disease"
  * text = "Sizda qandli diabet yoki og'ir buyrak kasalliklari bormi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Есть ли у вас диабет или тяжелые заболевания почек?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Do you have diabetes or severe kidney disease?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $v2-0532#Y "Yes"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Ha"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes"
  * answerOption[+].valueCoding = $v2-0532#N "No"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"

* item[+]
  * linkId = "tobacco-use"
  * text = "Sigaret yoki boshqa tamaki mahsulotlarini iste'mol qilasizmi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Употребляете ли вы сигареты или другие табачные изделия?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Do you use cigarettes or other tobacco products?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $sct#8392000 "Non-smoker"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q, chekmayman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет, не курю"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No, I don't smoke"
  * answerOption[+].valueCoding = $cerebrovascular-tobacco-use-cs#regular "Ha, muntazam chekaman (kuniga 10 tagacha sigaret)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да, курю регулярно (до 10 сигарет в день)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes, I smoke regularly (up to 10 cigarettes a day)"
  * answerOption[+].valueCoding = $cerebrovascular-tobacco-use-cs#heavy "Ha, ko'p chekaman (kuniga 11 va undan ortiq sigaret)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да, много курю (11 и более сигарет в день)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes, I smoke heavily (11 or more cigarettes a day)"

* item[+]
  * linkId = "stress-frequency"
  * text = "Kuchli stress yoki doimiy asabiy zo'riqishni boshdan kechirasizmi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Испытываете ли вы сильный стресс или постоянное нервное напряжение?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Do you experience severe stress or constant nervous tension?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $sct#1359825002 "Low perceived stress"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q, deyarli hech qachon"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет, почти никогда"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No, almost never"
  * answerOption[+].valueCoding = $cerebrovascular-stress-frequency-cs#occasionally "Vaqti-vaqti bilan (davriy ravishda)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Время от времени (периодически)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "From time to time (periodically)"
  * answerOption[+].valueCoding = $sct#1193534004 "High perceived stress"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Ha, doimo stress ostida yashayman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да, постоянно живу в стрессе"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes, I live under constant stress"

* item[+]
  * linkId = "diet"
  * text = "Kundalik ovqatlanishingizni qanday tasvirlagan bo'lardingiz?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Как бы вы описали свое ежедневное питание?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "How would you describe your daily diet?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $sct#226234005 "Healthy diet"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "To'g'ri ovqatlanaman (ko'p sabzavot, kam yog'li taom va tuz)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Питаюсь правильно (много овощей, мало жирного и соли)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "I eat healthily (plenty of vegetables, little fat and salt)"
  * answerOption[+].valueCoding = $cerebrovascular-diet-cs#sometimes_unhealthy "Ba'zan ortiqcha ovqatlanaman, ko'p yog'li, shirin va sho'r taom yeyman"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Иногда переедаю, ем много жирного, сладкого и соленого"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "I sometimes overeat and eat a lot of fatty, sweet and salty food"
  * answerOption[+].valueCoding = $cerebrovascular-diet-cs#unrestricted "O'zimni cheklamayman (ko'p yog'li, qovurilgan va shirin taom yeyman)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Не ограничиваю себя (ем много жирной, жареной и сладкой пищи)"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "I don't restrict myself (I eat a lot of fatty, fried and sweet food)"

* item[+]
  * linkId = "excess-weight"
  * text = "Bemorda ortiqcha vazn bormi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Есть ли у пациента избыточный вес?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Is the patient overweight?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $v2-0532#Y "Yes"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Ha"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes"
  * answerOption[+].valueCoding = $v2-0532#N "No"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"

* item[+]
  * linkId = "low-physical-activity"
  * text = "Kam harakat qilasizmi, kuniga 30 daqiqadan kam?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Мало двигаетесь, менее 30 минут в день?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Are you physically active less than 30 minutes a day?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $v2-0532#Y "Yes"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Ha"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes"
  * answerOption[+].valueCoding = $v2-0532#N "No"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"

* item[+]
  * linkId = "high-blood-pressure"
  * text = "Sizda qon bosimi oshishi (>140/90 mm sim. ust.) bo'ladimi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Бывает ли у вас повышенное давление (>140/90 мм рт. ст.)?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Do you have elevated blood pressure (>140/90 mmHg)?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $v2-0532#Y "Yes"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Ha"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes"
  * answerOption[+].valueCoding = $v2-0532#N "No"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"

* item[+]
  * linkId = "symptoms"
  * text = "Sizni quyidagi alomatlar bezovta qiladimi: odatiy jismoniy yuklamada hansirash, hayajonlanganda yoki jismoniy zo'riqishda ko'krakdagi og'riq, oyoqlarning shishishi, tez charchash, aqliy zo'riqish, uyqu buzilishi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Беспокоят ли вас симптомы: одышка при обычных физических нагрузках, боль в груди при волнении/физическом напряжении, отеки ног, высокая утомляемость, умственное напряжение, нарушения сна?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Are you bothered by any of these symptoms: shortness of breath on ordinary exertion, chest pain with emotional or physical strain, leg swelling, marked fatigue, mental strain, sleep disturbance?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $v2-0532#Y "Yes"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Ha"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes"
  * answerOption[+].valueCoding = $v2-0532#N "No"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"

* item[+]
  * linkId = "high-cholesterol"
  * text = "Sizda xolesterin darajasining oshishi kuzatilganmi?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Отмечалось ли у вас повышение уровня холестерина?"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Have you ever had elevated cholesterol?"
  * type = #coding
  * required = true
  * answerOption[+].valueCoding = $v2-0532#Y "Yes"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Ha"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Да"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "Yes"
  * answerOption[+].valueCoding = $v2-0532#N "No"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #uz
    * extension[content].valueString = "Yo'q"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #ru
    * extension[content].valueString = "Нет"
  * answerOption[=].valueCoding.display.extension[$translation-extension][+]
    * extension[lang].valueCode = #en
    * extension[content].valueString = "No"

// cerebrovascular-risk-result: the total and category computed by mis-backend, see the note at the top.
* item[+]
  * linkId = "cerebrovascular-risk-result"
  * text = "Tserebrovaskulyar patologiya xavfini baholash"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Оценка риска цереброваскулярной патологии"
    * extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Cerebrovascular disease risk assessment"
  * type = #group

  * item[+]
    * linkId = "cerebrovascular-risk-score"
    * text = "Xavf ballari yig'indisi (maks. 18)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #ru
        * extension[content].valueString = "Сумма баллов риска (макс. 18)"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #en
        * extension[content].valueString = "Risk point total (max 18)"
    * type = #integer
    * readOnly = true

  * item[+]
    * linkId = "cerebrovascular-risk-category"
    * text = "Xavf kategoriyasi"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #ru
        * extension[content].valueString = "Категория риска"
      * extension[$translation-extension][+]
        * extension[lang].valueCode = #en
        * extension[content].valueString = "Risk category"
    * type = #coding
    * readOnly = true
    * answerOption[+].valueCoding = $cerebrovascular-risk-category-v2-cs#low "Past xavf (0-2)"
    * answerOption[=].valueCoding.display.extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Низкий риск (0-2)"
    * answerOption[=].valueCoding.display.extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Low risk (0-2)"
    * answerOption[+].valueCoding = $cerebrovascular-risk-category-v2-cs#medium "O'rtacha xavf (3-8)"
    * answerOption[=].valueCoding.display.extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Средний риск (3-8)"
    * answerOption[=].valueCoding.display.extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "Medium risk (3-8)"
    * answerOption[+].valueCoding = $cerebrovascular-risk-category-v2-cs#high "Yuqori xavf (9-18)"
    * answerOption[=].valueCoding.display.extension[$translation-extension][+]
      * extension[lang].valueCode = #ru
      * extension[content].valueString = "Высокий риск (9-18)"
    * answerOption[=].valueCoding.display.extension[$translation-extension][+]
      * extension[lang].valueCode = #en
      * extension[content].valueString = "High risk (9-18)"

// Points: age 52 = 3, heredity 1, tobacco 1, stress 1, diet 1, excess weight yes = 1, other yes/no no = 0; total 8 = medium.
Instance: example-cerebrovascular-screening-v2-questionnaire-response
InstanceOf: UZCoreQuestionnaireResponse
Usage: #example
Title: "Tserebrovaskulyar patologiya skriningiga javob namunasi, 2-versiya"
Description: "Tserebrovaskulyar patologiyani erta aniqlash so'rovnomasining 2-versiyasiga to'ldirilgan javob namunasi"
* questionnaire = Canonical(CerebrovascularScreeningQuestionnaireV2)
* meta.source = "https://dhp.uz/fhir/source/dmed"
* status = #completed
* subject = Reference(example-salim)
* authored = "2026-12-23T10:15:00+05:00"
* language = #uz

* item[+]
  * linkId = "age"
  * answer[+].valueInteger = 52

* item[+]
  * linkId = "heredity"
  * answer[+].valueCoding = $cerebrovascular-heredity-cs#relative_before_50 "Ha, ota-ona yoki qarindoshlarda 50 yoshgacha"

* item[+]
  * linkId = "diabetes-or-kidney-disease"
  * answer[+].valueCoding = $v2-0532#N "No"

* item[+]
  * linkId = "tobacco-use"
  * answer[+].valueCoding = $cerebrovascular-tobacco-use-cs#regular "Ha, muntazam chekaman (kuniga 10 tagacha sigaret)"

* item[+]
  * linkId = "stress-frequency"
  * answer[+].valueCoding = $cerebrovascular-stress-frequency-cs#occasionally "Vaqti-vaqti bilan (davriy ravishda)"

* item[+]
  * linkId = "diet"
  * answer[+].valueCoding = $cerebrovascular-diet-cs#sometimes_unhealthy "Ba'zan ortiqcha ovqatlanaman, ko'p yog'li, shirin va sho'r taom yeyman"

* item[+]
  * linkId = "excess-weight"
  * answer[+].valueCoding = $v2-0532#Y "Yes"

* item[+]
  * linkId = "low-physical-activity"
  * answer[+].valueCoding = $v2-0532#N "No"

* item[+]
  * linkId = "high-blood-pressure"
  * answer[+].valueCoding = $v2-0532#N "No"

* item[+]
  * linkId = "symptoms"
  * answer[+].valueCoding = $v2-0532#N "No"

* item[+]
  * linkId = "high-cholesterol"
  * answer[+].valueCoding = $v2-0532#N "No"

* item[+]
  * linkId = "cerebrovascular-risk-result"
  * item[+]
    * linkId = "cerebrovascular-risk-score"
    * answer[+].valueInteger = 8
  * item[+]
    * linkId = "cerebrovascular-risk-category"
    * answer[+].valueCoding = $cerebrovascular-risk-category-v2-cs#medium "O'rtacha xavf (3-8)"
