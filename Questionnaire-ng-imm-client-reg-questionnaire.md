# NG Immunization Client Registration Questionnaire - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Immunization Client Registration Questionnaire**

## Questionnaire: NG Immunization Client Registration Questionnaire 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-client-reg-questionnaire | *Version*:0.0.0 |
| Active as of 2026-10-16 | *Computable Name*:NgImmClientRegQuestionnaire |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.35.9 | |

 
NPHCDA immunization client-registration and client-update form (IMMZ.C5, IMMZ.C6.3). 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "ng-imm-client-reg-questionnaire",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-client-reg-questionnaire",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.35.9"
  }],
  "version" : "0.0.0",
  "name" : "NgImmClientRegQuestionnaire",
  "title" : "NG Immunization Client Registration Questionnaire",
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
  "description" : "NPHCDA immunization client-registration and client-update form (IMMZ.C5, IMMZ.C6.3).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "item" : [{
    "linkId" : "client-information",
    "text" : "Client identifiers and demographic information",
    "type" : "group",
    "required" : true,
    "item" : [{
      "linkId" : "client-identifier",
      "text" : "Client identifier (repeat for each identification system)",
      "type" : "group",
      "required" : true,
      "repeats" : true,
      "item" : [{
        "linkId" : "client-identifier-value",
        "prefix" : "IMMZ.C.DE1",
        "text" : "Unique identifier value",
        "type" : "string",
        "required" : true
      },
      {
        "linkId" : "client-identifier-system",
        "text" : "Identifier system URI",
        "type" : "url",
        "required" : true
      }]
    },
    {
      "linkId" : "client-full-name",
      "prefix" : "IMMZ.C.DE2",
      "text" : "Full name of client",
      "type" : "string",
      "required" : true
    },
    {
      "linkId" : "client-given-name",
      "prefix" : "IMMZ.C.DE3",
      "text" : "First / given name of client",
      "type" : "string"
    },
    {
      "linkId" : "client-family-name",
      "prefix" : "IMMZ.C.DE4",
      "text" : "Family / surname of client",
      "type" : "string"
    },
    {
      "linkId" : "client-sex",
      "prefix" : "IMMZ.C.DE5",
      "text" : "Sex of client",
      "type" : "choice",
      "required" : true,
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-gender-vs"
    },
    {
      "linkId" : "record-created-date",
      "prefix" : "IMMZ.C.DE20",
      "text" : "Date client registration record was created",
      "type" : "date"
    },
    {
      "linkId" : "date-of-birth",
      "prefix" : "IMMZ.C.DE10",
      "text" : "Date of birth (known or administratively assigned)",
      "type" : "date"
    },
    {
      "linkId" : "age-weeks",
      "prefix" : "IMMZ.C.DE13",
      "text" : "Calculated age in weeks at the visit date",
      "type" : "quantity",
      "readOnly" : true
    },
    {
      "linkId" : "age-months",
      "prefix" : "IMMZ.C.DE13",
      "text" : "Calculated age in months at the visit date",
      "type" : "quantity",
      "readOnly" : true
    },
    {
      "linkId" : "age-years",
      "prefix" : "IMMZ.C.DE13",
      "text" : "Calculated age in years at the visit date",
      "type" : "quantity",
      "readOnly" : true
    },
    {
      "linkId" : "weight-at-birth",
      "prefix" : "IMMZ.C.DE212",
      "text" : "Weight at birth (kg)",
      "type" : "quantity"
    }]
  },
  {
    "linkId" : "residential-address",
    "text" : "Client residential address",
    "type" : "group",
    "item" : [{
      "linkId" : "residential-house-number",
      "prefix" : "IMMZ.C.DE22",
      "text" : "Residential house / building number",
      "type" : "string"
    },
    {
      "linkId" : "residential-street-settlement",
      "text" : "Residential village / settlement / street",
      "type" : "string"
    },
    {
      "linkId" : "residential-city",
      "prefix" : "IMMZ.C.DE23",
      "text" : "Town / city of residence",
      "type" : "string"
    },
    {
      "linkId" : "residential-ward",
      "prefix" : "IMMZ.C.DE24",
      "text" : "Administrative ward of residence",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-wards-vs"
    },
    {
      "linkId" : "residential-lga",
      "prefix" : "IMMZ.C.DE25",
      "text" : "Local Government Area (LGA) of residence",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-lgas-vs"
    },
    {
      "linkId" : "residential-state",
      "prefix" : "IMMZ.C.DE26",
      "text" : "State / FCT of residence",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-states-vs"
    }]
  },
  {
    "linkId" : "client-caregivers",
    "text" : "Client caregiver(s), guardians and contact persons",
    "type" : "group",
    "item" : [{
      "linkId" : "caregiver",
      "prefix" : "IMMZ.C.DE14",
      "text" : "Caregiver / next-of-kin record (repeat as needed)",
      "type" : "group",
      "repeats" : true,
      "item" : [{
        "linkId" : "caregiver-full-name",
        "prefix" : "IMMZ.C.DE15",
        "text" : "Caregiver full name",
        "type" : "string"
      },
      {
        "linkId" : "caregiver-given-name",
        "prefix" : "IMMZ.C.DE16",
        "text" : "Caregiver first / given name",
        "type" : "string"
      },
      {
        "linkId" : "caregiver-family-name",
        "prefix" : "IMMZ.C.DE17",
        "text" : "Caregiver surname",
        "type" : "string"
      },
      {
        "linkId" : "caregiver-gsm",
        "prefix" : "IMMZ.C.DE18",
        "text" : "Caregiver GSM / mobile number",
        "type" : "string"
      },
      {
        "linkId" : "caregiver-relationship",
        "prefix" : "IMMZ.C.DE27",
        "text" : "Relationship of caregiver to client",
        "type" : "choice",
        "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-relationships-vs"
      },
      {
        "linkId" : "caregiver-address-line",
        "prefix" : "IMMZ.C.DE19",
        "text" : "Caregiver address / house number",
        "type" : "string"
      },
      {
        "linkId" : "caregiver-street-settlement",
        "prefix" : "IMMZ.C.DE28",
        "text" : "Caregiver village / settlement / street",
        "type" : "string"
      },
      {
        "linkId" : "caregiver-city",
        "prefix" : "IMMZ.C.DE29",
        "text" : "Caregiver town / city",
        "type" : "string"
      },
      {
        "linkId" : "caregiver-ward",
        "prefix" : "IMMZ.C.DE30",
        "text" : "Caregiver administrative ward",
        "type" : "choice",
        "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-wards-vs"
      },
      {
        "linkId" : "caregiver-lga",
        "prefix" : "IMMZ.C.DE31",
        "text" : "Caregiver local government area",
        "type" : "choice",
        "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-lgas-vs"
      },
      {
        "linkId" : "caregiver-state",
        "prefix" : "IMMZ.C.DE32",
        "text" : "Caregiver state / FCT",
        "type" : "choice",
        "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-states-vs"
      }]
    }]
  },
  {
    "linkId" : "maternal-other-children",
    "text" : "Mother's other children (siblings)",
    "type" : "group",
    "item" : [{
      "linkId" : "sibling",
      "text" : "Sibling (repeat for each of the mother's other children)",
      "type" : "group",
      "repeats" : true,
      "item" : [{
        "linkId" : "sibling-given-name",
        "prefix" : "IMMZ.C.DE33",
        "text" : "Sibling first / given name",
        "type" : "string"
      },
      {
        "linkId" : "sibling-family-name",
        "prefix" : "IMMZ.C.DE34",
        "text" : "Sibling surname",
        "type" : "string"
      },
      {
        "linkId" : "sibling-birth-year",
        "prefix" : "IMMZ.C.DE35",
        "text" : "Sibling year of birth",
        "type" : "integer"
      },
      {
        "linkId" : "sibling-sex",
        "prefix" : "IMMZ.C.DE36",
        "text" : "Sibling sex",
        "type" : "choice",
        "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-gender-vs"
      },
      {
        "linkId" : "sibling-health-status",
        "prefix" : "IMMZ.C.DE37",
        "text" : "Sibling current health status",
        "type" : "choice",
        "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-sibling-health-status-vs"
      }]
    }]
  },
  {
    "linkId" : "client-clinical-status",
    "text" : "Relevant client clinical status",
    "type" : "group",
    "item" : [{
      "linkId" : "client-hiv-status",
      "prefix" : "IMMZ.C.DE38",
      "text" : "Client HIV status",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-status-vs"
    },
    {
      "linkId" : "client-pregnancy-status",
      "prefix" : "IMMZ.C.DE39",
      "text" : "Client pregnancy status",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-pregnancy-status-vs"
    }]
  }]
}

```
