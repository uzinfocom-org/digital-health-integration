CodeSystem: PublicHealthSamplingActTemplateCS
Id: public-health-sampling-act-template-cs
Title: "Public health sampling act template"
Description: "Act templates of the LIS SES (Shakllar → Dalolatnoma) for water, air, soil and food that the SES employee chooses in the \"Akt namunasi\" field of the sampling act. The property inspectionType gives the inspection type for which the LIS SES offers the template."
* insert OriginalCodeSystemDraft(public-health-sampling-act-template-cs)
* ^property[0].code = #inspectionType
* ^property[=].description = "Inspection type for which the LIS SES offers the template, a code of PublicHealthInspectionTypeCS"
* ^property[=].type = #Coding

* #sanact-0001-00001 "Suvdan namuna olish dalolatnomasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Акт отбора проб воды"
  * ^designation[+].language = #en
  * ^designation[=].value = "Water sampling act"
  * ^property[0].code = #inspectionType
  * ^property[=].valueCoding = PublicHealthInspectionTypeCS#sanins-0001-00001
* #sanact-0001-00002 "Havo namuna olish dalolatnomasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Акт отбора проб воздуха"
  * ^designation[+].language = #en
  * ^designation[=].value = "Air sampling act"
  * ^property[0].code = #inspectionType
  * ^property[=].valueCoding = PublicHealthInspectionTypeCS#sanins-0001-00002
* #sanact-0001-00003 "AKT mikroiqlim"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Акт микроклимата"
  * ^designation[+].language = #en
  * ^designation[=].value = "Microclimate act"
  * ^property[0].code = #inspectionType
  * ^property[=].valueCoding = PublicHealthInspectionTypeCS#sanins-0001-00002
* #sanact-0001-00004 "Tuproq namunasi olish dalolatnomasi"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Акт отбора проб почвы"
  * ^designation[+].language = #en
  * ^designation[=].value = "Soil sampling act"
  * ^property[0].code = #inspectionType
  * ^property[=].valueCoding = PublicHealthInspectionTypeCS#sanins-0001-00003
* #sanact-0001-00005 "Oziq-ovqat mahsulotlaridan namuna olish"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Акт отбора проб пищевых продуктов"
  * ^designation[+].language = #en
  * ^designation[=].value = "Food product sampling act"
  * ^property[0].code = #inspectionType
  * ^property[=].valueCoding = PublicHealthInspectionTypeCS#sanins-0001-00004
