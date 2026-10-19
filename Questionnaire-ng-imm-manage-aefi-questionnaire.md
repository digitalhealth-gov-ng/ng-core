# NG Immunization Manage AEFI Questionnaire - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Immunization Manage AEFI Questionnaire**

## Questionnaire: NG Immunization Manage AEFI Questionnaire 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-manage-aefi-questionnaire | *Version*:0.0.0 |
| Active as of 2026-10-16 | *Computable Name*:NgImmManageAefiQuestionnaire |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.35.12 | |

 
IMMZ.J Manage and Report AEFI; client reaction and associated dose/health-certificate fields. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "ng-imm-manage-aefi-questionnaire",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-manage-aefi-questionnaire",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.35.12"
  }],
  "version" : "0.0.0",
  "name" : "NgImmManageAefiQuestionnaire",
  "title" : "NG Immunization Manage AEFI Questionnaire",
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
  "description" : "IMMZ.J Manage and Report AEFI; client reaction and associated dose/health-certificate fields.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "item" : [{
    "linkId" : "aefi-reaction",
    "text" : "AEFI reaction and clinical findings",
    "type" : "group",
    "item" : [{
      "linkId" : "reaction-date",
      "prefix" : "IMMZ.J.DE1",
      "text" : "Reaction date (onset of event)",
      "type" : "date"
    },
    {
      "linkId" : "reaction-observation-id",
      "prefix" : "IMMZ.J.DE2",
      "text" : "Reaction Observation ID",
      "type" : "string"
    },
    {
      "linkId" : "complaint",
      "prefix" : "IMMZ.J.DE3",
      "text" : "Complaint presented by the client or caregiver",
      "type" : "string"
    },
    {
      "linkId" : "reaction-manifestation",
      "prefix" : "IMMZ.J.DE4",
      "text" : "Reaction manifestation or sign (e.g., rash, swelling)",
      "type" : "string",
      "repeats" : true
    },
    {
      "linkId" : "reaction-severity",
      "prefix" : "IMMZ.J.DE5",
      "text" : "Reaction severity",
      "type" : "choice",
      "answerValueSet" : "http://hl7.org/fhir/ValueSet/reaction-event-severity"
    },
    {
      "linkId" : "reaction-outcome",
      "prefix" : "IMMZ.J.DE6",
      "text" : "Reaction outcome",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-imm-clinical-status-vs"
    }]
  },
  {
    "linkId" : "vaccine-dose-context",
    "text" : "Associated vaccination dose context",
    "type" : "group",
    "item" : [{
      "linkId" : "dose-number",
      "prefix" : "IMMZ.J.DE7",
      "text" : "Dose number within vaccine series (integer >= 0)",
      "type" : "integer"
    },
    {
      "linkId" : "total-doses-in-series",
      "prefix" : "IMMZ.J.DE8",
      "text" : "Total recommended doses in series (integer > 0)",
      "type" : "integer"
    }]
  },
  {
    "linkId" : "diseases-targeted",
    "text" : "Vaccine-preventable disease(s) targeted by the associated vaccine (select all that apply)",
    "type" : "group",
    "item" : [{
      "linkId" : "target-tuberculosis",
      "prefix" : "IMMZ.J.DE9",
      "text" : "Tuberculosis",
      "type" : "boolean"
    },
    {
      "linkId" : "target-hepatitis-b",
      "prefix" : "IMMZ.J.DE10",
      "text" : "Type B viral hepatitis",
      "type" : "boolean"
    },
    {
      "linkId" : "target-polio",
      "prefix" : "IMMZ.J.DE11",
      "text" : "Poliomyelitis",
      "type" : "boolean"
    },
    {
      "linkId" : "target-pneumococcal",
      "prefix" : "IMMZ.J.DE12",
      "text" : "Pneumococcal disease",
      "type" : "boolean"
    },
    {
      "linkId" : "target-diphtheria",
      "prefix" : "IMMZ.J.DE13",
      "text" : "Diptheria",
      "type" : "boolean"
    },
    {
      "linkId" : "target-hib",
      "prefix" : "IMMZ.J.DE14",
      "text" : "Haemophilus influenza type B",
      "type" : "boolean"
    },
    {
      "linkId" : "target-pertussis",
      "prefix" : "IMMZ.J.DE15",
      "text" : "Pertusis",
      "type" : "boolean"
    },
    {
      "linkId" : "target-tetanus",
      "prefix" : "IMMZ.J.DE16",
      "text" : "Tetanus",
      "type" : "boolean"
    },
    {
      "linkId" : "target-rotavirus",
      "prefix" : "IMMZ.J.DE17",
      "text" : "Enteritis due to rotavirus",
      "type" : "boolean"
    },
    {
      "linkId" : "target-hpv-infection",
      "prefix" : "IMMZ.J.DE18",
      "text" : "Human papilloma virus infection",
      "type" : "boolean"
    },
    {
      "linkId" : "target-malaria",
      "prefix" : "IMMZ.J.DE19",
      "text" : "Malaria",
      "type" : "boolean"
    },
    {
      "linkId" : "target-yellow-fever",
      "prefix" : "IMMZ.J.DE20",
      "text" : "Yellow fever",
      "type" : "boolean"
    },
    {
      "linkId" : "target-measles",
      "prefix" : "IMMZ.J.DE21",
      "text" : "Measles",
      "type" : "boolean"
    },
    {
      "linkId" : "target-meningococcal-a",
      "prefix" : "IMMZ.J.DE22",
      "text" : "Men A",
      "type" : "boolean"
    },
    {
      "linkId" : "target-covid-19",
      "prefix" : "IMMZ.J.DE23",
      "text" : "COVID-19",
      "type" : "boolean"
    },
    {
      "linkId" : "target-hpv-additional",
      "prefix" : "IMMZ.J.DE24",
      "text" : "HPV",
      "type" : "boolean"
    }]
  },
  {
    "linkId" : "vaccine-follow-up",
    "text" : "Vaccination follow-up",
    "type" : "group",
    "item" : [{
      "linkId" : "next-dose-due-date",
      "prefix" : "IMMZ.J.DE25",
      "text" : "Due date of next dose, if required",
      "type" : "date"
    }]
  },
  {
    "linkId" : "certificate-metadata",
    "text" : "Immunization health certificate information",
    "type" : "group",
    "item" : [{
      "linkId" : "health-certificate-id",
      "prefix" : "IMMZ.J.DE26",
      "text" : "Health Certificate Identifier (HCID)",
      "type" : "string"
    },
    {
      "linkId" : "certificate-valid-from",
      "prefix" : "IMMZ.J.DE27",
      "text" : "Certificate valid from",
      "type" : "dateTime"
    },
    {
      "linkId" : "certificate-valid-until",
      "prefix" : "IMMZ.J.DE28",
      "text" : "Certificate valid until",
      "type" : "dateTime"
    },
    {
      "linkId" : "certificate-scheme-version",
      "prefix" : "IMMZ.J.DE29",
      "text" : "Certificate scheme version",
      "type" : "string"
    }]
  }]
}

```
