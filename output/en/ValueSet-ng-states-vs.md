# NG States VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG States VS 

 **References** 

* [NG DR-TB Treatment Register](StructureDefinition-NgDRTBTreatmentRegister.md)
* [NG HIV National ART Register](StructureDefinition-NgHivArtRegister.md)
* [NG HIV Enhanced Adherence Counselling Monitoring Register](StructureDefinition-NgHivEacRegister.md)
* [NG HIV Integrated Laboratory Monitoring Register](StructureDefinition-NgHivIntLabMonitoringRegister.md)
* [NG HIV Pharmacy Daily Worksheet](StructureDefinition-NgHivPharmacyDailyWorksheet.md)
* [NG HIV Tracking Register](StructureDefinition-NgHivTrackingRegister.md)
* [NG TB Community and Facility Referral Register](StructureDefinition-NgTBCommunityFacilityReferralRegister.md)
* [NG TB Presumptive Register](StructureDefinition-NgTBPresumptiveRegister.md)
* [NG TB Specimen Shipment Register](StructureDefinition-NgTBSpecimenShipmentRegister.md)
* [NG Location](StructureDefinition-ng-location.md)
* [NG Organization](StructureDefinition-ng-organization.md)
* [NG Patient](StructureDefinition-ng-patient.md)
* [NG DR-TB Patient Discharge Questionnaire](Questionnaire-ng-drtb-patient-discharge-questionnaire.md)
* [NG HIV Combined Pharmacy Order Form Questionnaire](Questionnaire-ng-hiv-pharmacy-order-questionnaire.md)
* [NG HIV Care and Treatment Transfer Form Questionnaire](Questionnaire-ng-hiv-transfer-form-questionnaire.md)
* [NG Immunization Client Registration Questionnaire](Questionnaire-ng-imm-client-reg-questionnaire.md)
* [NG Immunization Client History Update Questionnaire](Questionnaire-ng-imm-client-update-questionnaire.md)
* [NG Immunization Facility Registration Questionnaire](Questionnaire-ng-imm-facility-reg-questionnaire.md)
* [NG TB Patient Referral/Transfer Questionnaire](Questionnaire-ng-tb-patient-referral-transfer-questionnaire.md)
* [NG TB Specimen Examination Request Questionnaire](Questionnaire-ng-tb-specimen-examination-request-questionnaire.md)
* [NG TB Treatment Interruption Tracking Questionnaire](Questionnaire-ng-tb-treatment-interruption-tracking-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-states-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-states-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.149"
  }],
  "version" : "0.1.0",
  "name" : "NgStatesVS",
  "title" : "NG States VS",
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
  "description" : "The state where a person or a facility is.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-states-cs"
    }]
  }
}

```
