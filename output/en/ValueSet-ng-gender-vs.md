# NG Gender or Sex VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Gender or Sex VS 

 **References** 

* [NG DR-TB Treatment Register](StructureDefinition-NgDRTBTreatmentRegister.md)
* [NG HIV National ART Register](StructureDefinition-NgHivArtRegister.md)
* [NG HIV Enhanced Adherence Counselling Monitoring Register](StructureDefinition-NgHivEacRegister.md)
* [NG HIV Integrated Laboratory Monitoring Register](StructureDefinition-NgHivIntLabMonitoringRegister.md)
* [NG HIV Pharmacy Daily Worksheet](StructureDefinition-NgHivPharmacyDailyWorksheet.md)
* [NG HIV Tracking Register](StructureDefinition-NgHivTrackingRegister.md)
* [NG LGA/Health Facility Tuberculosis Central Register](StructureDefinition-NgTBCentralRegister.md)
* [NG TB Community and Facility Referral Register](StructureDefinition-NgTBCommunityFacilityReferralRegister.md)
* [NG TB Facility Contact Management Register](StructureDefinition-NgTBFacilityContactManagementRegister.md)
* [NG TB Laboratory Register](StructureDefinition-NgTBLaboratoryRegister.md)
* [NG TB Presumptive Register](StructureDefinition-NgTBPresumptiveRegister.md)
* [NG Patient](StructureDefinition-ng-patient.md)
* [NG RelatedPerson](StructureDefinition-ng-related-person.md)
* [NG Immunization Defaulter Tracking Questionnaire](Questionnaire-ng-defaulter-tracker-questionnaire.md)
* [NG HIV Enhanced Adherence Counselling Form Questionnaire](Questionnaire-ng-hiv-eac-form-questionnaire.md)
* [NG HIV Integrated Laboratory Order and Result Form Questionnaire](Questionnaire-ng-hiv-int-lab-form-questionnaire.md)
* [NG HIV Combined Pharmacy Order Form Questionnaire](Questionnaire-ng-hiv-pharmacy-order-questionnaire.md)
* [NG HIV Care and Treatment Transfer Form Questionnaire](Questionnaire-ng-hiv-transfer-form-questionnaire.md)
* [NG Immunization Client Registration Questionnaire](Questionnaire-ng-imm-client-reg-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-gender-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-gender-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.20"
  }],
  "version" : "0.1.0",
  "name" : "NgGenderVS",
  "title" : "NG Gender or Sex VS",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "A subset of the administrative gender codes including only 'male' and 'female'",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://hl7.org/fhir/administrative-gender",
      "version" : "4.0.1",
      "concept" : [{
        "code" : "male",
        "display" : "Male"
      },
      {
        "code" : "female",
        "display" : "Female"
      }]
    }]
  }
}

```
