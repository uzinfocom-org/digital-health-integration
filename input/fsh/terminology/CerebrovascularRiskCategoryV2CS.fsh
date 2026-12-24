CodeSystem: CerebrovascularRiskCategoryV2CS
Id: cerebrovascular-risk-category-v2-cs
Title: "Cerebrovascular disease risk categories, version 2"
Description: "Risk categories derived from the score of version 2 of the cerebrovascular disease early-detection questionnaire"
* insert OriginalCodeSystem(cerebrovascular-risk-category-v2-cs)

* #low "Past xavf (0-2)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Низкий риск (0-2)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Low risk (0-2)"
* #medium "O'rtacha xavf (3-8)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Средний риск (3-8)"
  * ^designation[+].language = #en
  * ^designation[=].value = "Medium risk (3-8)"
* #high "Yuqori xavf (9-18)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Высокий риск (9-18)"
  * ^designation[+].language = #en
  * ^designation[=].value = "High risk (9-18)"
