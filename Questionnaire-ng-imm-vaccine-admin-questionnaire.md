# NG Immunization Vaccine Administration Questionnaire - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Immunization Vaccine Administration Questionnaire**

## Questionnaire: NG Immunization Vaccine Administration Questionnaire 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-vaccine-admin-questionnaire | *Version*:0.0.0 |
| Active as of 2026-10-16 | *Computable Name*:NgImmVaccineAdminQuestionnaire |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.35.13 | |

 
IMMZ.D Administer Vaccine: NPHCDA core data elements and Nigeria immunization terminology. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "ng-imm-vaccine-admin-questionnaire",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-vaccine-admin-questionnaire",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.35.13"
  }],
  "version" : "0.0.0",
  "name" : "NgImmVaccineAdminQuestionnaire",
  "title" : "NG Immunization Vaccine Administration Questionnaire",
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
  "description" : "IMMZ.D Administer Vaccine: NPHCDA core data elements and Nigeria immunization terminology.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "item" : [{
    "linkId" : "facility-session",
    "text" : "Facility and immunization session",
    "type" : "group",
    "item" : [{
      "linkId" : "facility-name",
      "prefix" : "IMMZ.D.DE-X1",
      "text" : "Name of health facility",
      "type" : "string"
    },
    {
      "linkId" : "facility-ownership",
      "prefix" : "IMMZ.D.DE-X2",
      "text" : "Facility type / ownership (public, private or faith-based)",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-organization-owner-vs"
    },
    {
      "linkId" : "session-type",
      "prefix" : "IMMZ.D.DE-X3",
      "text" : "Immunization session type (fixed, outreach or mobile)",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-immunization-session-type-vs"
    }]
  },
  {
    "linkId" : "vaccine-safety",
    "text" : "Vaccine selection and contraindication screening",
    "type" : "group",
    "required" : true,
    "item" : [{
      "linkId" : "vaccine-type",
      "prefix" : "IMMZ.D.DE4",
      "text" : "Vaccine type administered or considered",
      "type" : "choice",
      "required" : true,
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-vaccine-local-vs"
    },
    {
      "linkId" : "contraindicated",
      "prefix" : "IMMZ.D.DE5",
      "text" : "Is this immunization contraindicated for this client?",
      "type" : "boolean"
    },
    {
      "linkId" : "contraindications",
      "prefix" : "IMMZ.D.DE-X4",
      "text" : "Contraindications to immunization (select all that apply)",
      "type" : "choice",
      "enableWhen" : [{
        "question" : "contraindicated",
        "operator" : "=",
        "answerBoolean" : true
      }],
      "repeats" : true,
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-vaccine-contraindication-vs"
    }]
  },
  {
    "linkId" : "administration-details",
    "text" : "Administration details",
    "type" : "group",
    "item" : [{
      "linkId" : "vaccination-datetime",
      "prefix" : "IMMZ.D.DE7",
      "text" : "Date and time of vaccination",
      "type" : "dateTime"
    },
    {
      "linkId" : "administering-center",
      "prefix" : "IMMZ.D.DE8",
      "text" : "Vaccine administering centre (registered Location reference)",
      "type" : "choice",
      "repeats" : false,
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-facility-type-vs"
    },
    {
      "linkId" : "vaccine-batch-number",
      "prefix" : "IMMZ.D.DE9",
      "text" : "Manufacturer vaccine batch / lot number",
      "type" : "string"
    },
    {
      "linkId" : "vaccine-expiration-date",
      "prefix" : "IMMZ.D.DE10",
      "text" : "Vaccine expiration date (last day of month if month/year only)",
      "type" : "date"
    },
    {
      "linkId" : "administration-site",
      "prefix" : "IMMZ.D.DE11",
      "text" : "Body site where vaccine was administered",
      "type" : "choice",
      "answerOption" : [{
        "valueString" : "Right upper arm"
      },
      {
        "valueString" : "Left upper arm"
      },
      {
        "valueString" : "Mouth"
      },
      {
        "valueString" : "Antero lateral aspect of right thigh"
      },
      {
        "valueString" : "Antero lateral aspect of left thigh"
      }]
    },
    {
      "linkId" : "administration-route",
      "prefix" : "IMMZ.D.DE12",
      "text" : "Route of vaccine administration",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-immunization-route-vs"
    },
    {
      "linkId" : "administered-dose-quantity",
      "prefix" : "IMMZ.D.DE13",
      "text" : "Dose quantity administered (positive quantity with unit)",
      "type" : "quantity"
    },
    {
      "linkId" : "administering-health-worker-id",
      "prefix" : "IMMZ.D.DE14",
      "text" : "Identifier of administering health worker",
      "type" : "string"
    }]
  }]
}

```
