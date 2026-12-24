CodeSystem: CerebrovascularDietCS
Id: cerebrovascular-diet-cs
Title: "Cerebrovascular screening v2: daily diet answers"
Description: "Answer codes for the patient's daily diet, version 2 of the cerebrovascular disease early-detection questionnaire"
* insert OriginalCodeSystem(cerebrovascular-diet-cs)

* #sometimes_unhealthy "Ba'zan ortiqcha ovqatlanaman, ko'p yog'li, shirin va sho'r taom yeyman"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Иногда переедаю, ем много жирного, сладкого и соленого"
  * ^designation[+].language = #en
  * ^designation[=].value = "I sometimes overeat and eat a lot of fatty, sweet and salty food"
* #unrestricted "O'zimni cheklamayman (ko'p yog'li, qovurilgan va shirin taom yeyman)"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Не ограничиваю себя (ем много жирной, жареной и сладкой пищи)"
  * ^designation[+].language = #en
  * ^designation[=].value = "I don't restrict myself (I eat a lot of fatty, fried and sweet food)"
