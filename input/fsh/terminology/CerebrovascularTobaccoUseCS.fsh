CodeSystem: CerebrovascularTobaccoUseCS
Id: cerebrovascular-tobacco-use-cs
Title: "Cerebrovascular screening v2: tobacco use answers"
Description: "Answer codes for cigarette and other tobacco use, version 2 of the cerebrovascular disease early-detection questionnaire"
* insert OriginalCodeSystem(cerebrovascular-tobacco-use-cs)

* #regular "Ha, muntazam chekaman (kuniga 10 tagacha sigaret)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Да, курю регулярно (до 10 сигарет в день)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Yes, I smoke regularly (up to 10 cigarettes a day)"
* #heavy "Ha, ko'p chekaman (kuniga 11 va undan ortiq sigaret)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Да, много курю (11 и более сигарет в день)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Yes, I smoke heavily (11 or more cigarettes a day)"
