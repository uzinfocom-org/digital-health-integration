CodeSystem: CerebrovascularHeredityCS
Id: cerebrovascular-heredity-cs
Title: "Cerebrovascular screening v2: heredity answers"
Description: "Answer codes for heart disease or stroke in blood relatives, version 2 of the cerebrovascular disease early-detection questionnaire"
* insert OriginalCodeSystem(cerebrovascular-heredity-cs)

* #none "Yo'q, bo'lmagan"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Нет, не было"
  * ^designation[+].language = #en
  * ^designation[=].value = "No"
* #relative_before_50 "Ha, ota-ona yoki qarindoshlarda 50 yoshgacha"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Да, у родителей/родственников в возрасте до 50 лет"
  * ^designation[+].language = #en
  * ^designation[=].value = "Yes, in parents or relatives before age 50"
* #two_or_more_relatives "Ha, ikki va undan ortiq yaqin qarindoshlarda"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Да, у двух и более близких родственников"
  * ^designation[+].language = #en
  * ^designation[=].value = "Yes, in two or more close relatives"
