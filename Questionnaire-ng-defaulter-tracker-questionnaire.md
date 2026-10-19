# NG Immunization Defaulter Tracking Questionnaire - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Immunization Defaulter Tracking Questionnaire**

## Questionnaire: NG Immunization Defaulter Tracking Questionnaire 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-defaulter-tracker-questionnaire | *Version*:0.0.0 |
| Active as of 2026-10-16 | *Computable Name*:NgImmDefaulterTrackerQuestionnaire |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.35.2 | |

 
Tracks clients missing scheduled vaccination appointments based on NPHCDA IMMZ.F.DE1–DE13. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "ng-defaulter-tracker-questionnaire",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-defaulter-tracker-questionnaire",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.35.2"
  }],
  "version" : "0.0.0",
  "name" : "NgImmDefaulterTrackerQuestionnaire",
  "title" : "NG Immunization Defaulter Tracking Questionnaire",
  "status" : "active",
  "experimental" : false,
  "subjectType" : ["Patient"],
  "date" : "2026-10-16",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Tracks clients missing scheduled vaccination appointments based on NPHCDA IMMZ.F.DE1–DE13.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "item" : [{
    "linkId" : "client-information",
    "text" : "Client information",
    "type" : "group",
    "required" : true,
    "item" : [{
      "linkId" : "client-name",
      "prefix" : "IMMZ.F.DE1",
      "text" : "Client's full name",
      "type" : "string",
      "required" : true
    },
    {
      "linkId" : "client-sex",
      "prefix" : "IMMZ.F.DE2",
      "text" : "Sex of client",
      "type" : "choice",
      "required" : true,
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-gender-vs"
    },
    {
      "linkId" : "client-age-months",
      "prefix" : "IMMZ.F.DE3",
      "text" : "Client's age in completed months at assessment",
      "type" : "integer",
      "required" : true
    }]
  },
  {
    "linkId" : "caregiver-contact",
    "text" : "Caregiver contact and address",
    "type" : "group",
    "item" : [{
      "linkId" : "caregiver-name",
      "prefix" : "IMMZ.F.DE4",
      "text" : "Caregiver's full name",
      "type" : "string"
    },
    {
      "linkId" : "caregiver-phone",
      "prefix" : "IMMZ.F.DE5",
      "text" : "Caregiver's phone number",
      "type" : "string"
    },
    {
      "linkId" : "caregiver-relationship",
      "prefix" : "IMMZ.F.DE6",
      "text" : "Caregiver's relationship to client",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-relationships-vs"
    },
    {
      "linkId" : "caregiver-address-line",
      "prefix" : "IMMZ.F.DE7",
      "text" : "Caregiver's address line / street or settlement",
      "type" : "string"
    },
    {
      "linkId" : "caregiver-city",
      "prefix" : "IMMZ.F.DE8",
      "text" : "Caregiver's city / town",
      "type" : "string"
    },
    {
      "linkId" : "caregiver-ward",
      "prefix" : "IMMZ.F.DE9",
      "text" : "Caregiver's administrative ward",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-wards-vs"
    },
    {
      "linkId" : "caregiver-lga",
      "prefix" : "IMMZ.F.DE10",
      "text" : "Caregiver's Local Government Area",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-lgas-vs"
    }]
  },
  {
    "linkId" : "missed-appointment",
    "text" : "Missed immunization appointment",
    "type" : "group",
    "required" : true,
    "repeats" : true,
    "item" : [{
      "linkId" : "missed-immunizations",
      "prefix" : "IMMZ.F.DE11",
      "text" : "Immunization missed (select all that apply)",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-vaccine-local-vs"
    },
    {
      "linkId" : "missed-due-date",
      "prefix" : "IMMZ.F.DE12",
      "text" : "Date immunization was due",
      "type" : "date",
      "required" : true
    },
    {
      "linkId" : "missed-reason",
      "prefix" : "IMMZ.F.DE13",
      "text" : "Reason(s) for missed vaccination appointment",
      "type" : "string"
    }]
  }]
}

```
