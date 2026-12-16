CodeSystem: PublicHealthLabReportTypeCS
Id: public-health-lab-report-type-cs
Title: "Public health laboratory report type"
Description: "Report types of the LIS SES public health laboratories that the UZ Core lab-report-types-cs code system does not cover. The other report types use lab-report-types-cs codes."
* insert OriginalCodeSystemDraft(public-health-lab-report-type-cs)

* #lab-rep-152 "Havo namunalarini tekshirish bo'yicha sonli bayonnoma"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Числовой протокол проверки образцов воздуха"
  * ^designation[+].language = #en
  * ^designation[=].value = "Numerical protocol for air sample testing"
