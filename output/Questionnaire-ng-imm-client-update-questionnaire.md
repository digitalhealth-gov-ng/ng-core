# NG Immunization Client History Update Questionnaire - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Immunization Client History Update Questionnaire**

## Questionnaire: NG Immunization Client History Update Questionnaire 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-client-update-questionnaire | *Version*:0.0.0 |
| Active as of 2026-10-16 | *Computable Name*:NgImmClientUpdateQuestionnaire |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.35.10 | |

 
Update client immunization history from the NPHCDA IMMZ.C1 core data element dictionary (IMMZ.C6 Update client history). 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "ng-imm-client-update-questionnaire",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-client-update-questionnaire",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.35.10"
  }],
  "version" : "0.0.0",
  "name" : "NgImmClientUpdateQuestionnaire",
  "title" : "NG Immunization Client History Update Questionnaire",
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
  "description" : "Update client immunization history from the NPHCDA IMMZ.C1 core data element dictionary (IMMZ.C6 Update client history).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "item" : [{
    "linkId" : "client-history-status",
    "text" : "Client vaccination-series and clinical status",
    "type" : "group",
    "item" : [{
      "linkId" : "primary-series-completed",
      "prefix" : "IMMZ.C1.DE263",
      "text" : "Has the client completed the applicable vaccine primary series?",
      "type" : "boolean"
    },
    {
      "linkId" : "client-hiv-status",
      "prefix" : "IMMZ.C1.DE204",
      "text" : "Current HIV status of client",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-status-vs"
    }]
  },
  {
    "linkId" : "vaccine-dose-history",
    "text" : "Historical dates of vaccine administration",
    "type" : "group",
    "item" : [{
      "linkId" : "bcg-date",
      "prefix" : "IMMZ.C1.DE243",
      "text" : "Date BCG dose was administered",
      "type" : "date"
    },
    {
      "linkId" : "hepb-birth-date",
      "prefix" : "IMMZ.CI.DE254",
      "text" : "Date HepB 0 dose was administered",
      "type" : "date"
    },
    {
      "linkId" : "bopv-birth-date",
      "prefix" : "IMMZ.C1.DE214",
      "text" : "Date Polio (bOPV0) dose was administered",
      "type" : "date"
    },
    {
      "linkId" : "pentavalent-1-date",
      "prefix" : "IMMZ.C1.DE-Y10",
      "text" : "Date pentavalent 1 dose was administered",
      "type" : "date"
    },
    {
      "linkId" : "opv-1-date",
      "prefix" : "IMMZ.C1.DE212",
      "text" : "Date OPV 1 dose was administered",
      "type" : "date"
    },
    {
      "linkId" : "pcv-1-date",
      "prefix" : "IMMZ.C1.DE-Y11",
      "text" : "Date PCV 1 dose was administered",
      "type" : "date"
    },
    {
      "linkId" : "rotavirus-1-date",
      "prefix" : "IMMZ.C1.DE143",
      "text" : "Date Rotavirus 1 dose was administered",
      "type" : "date"
    },
    {
      "linkId" : "ipv-1-date",
      "prefix" : "IMMZ.C1.DE13",
      "text" : "Date IPV 1 was administered",
      "type" : "date"
    },
    {
      "linkId" : "opv-2-date",
      "prefix" : "IMMZ.C1.DE14",
      "text" : "Date OPV 2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "pcv-2-date",
      "prefix" : "IMMZ.C1.DE15",
      "text" : "Date PCV 2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "pentavalent-2-date",
      "prefix" : "IMMZ.C1.DE16",
      "text" : "Date Pentavalent 2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "rotavirus-2-date",
      "prefix" : "IMMZ.C1.DE17",
      "text" : "Date Rotavirus 2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "opv-3-date",
      "prefix" : "IMMZ.C1.DE18",
      "text" : "Date OPV 3 was administered",
      "type" : "date"
    },
    {
      "linkId" : "pentavalent-3-date",
      "prefix" : "IMMZ.C1.DE19",
      "text" : "Date Pentavalent 3 was administered",
      "type" : "date"
    },
    {
      "linkId" : "pcv-3-date",
      "prefix" : "IMMZ.C1.DE20",
      "text" : "Date PCV 3 was administered",
      "type" : "date"
    },
    {
      "linkId" : "rotavirus-3-date",
      "prefix" : "IMMZ.C1.DE21",
      "text" : "Date  Rotavirus 3 was administered",
      "type" : "date"
    },
    {
      "linkId" : "ipv-2-date",
      "prefix" : "IMMZ.C1.DE22",
      "text" : "Date IPV 2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "malaria-1-date",
      "prefix" : "IMMZ.C1.DE-Y1",
      "text" : "Date  Malaria 1 was administered",
      "type" : "date"
    },
    {
      "linkId" : "malaria-2-date",
      "prefix" : "IMMZ.C1.DE-Y2",
      "text" : "Date  Malaria 2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "malaria-3-date",
      "prefix" : "IMMZ.C1.DE-Y3",
      "text" : "Date  Malaria 3 was administered",
      "type" : "date"
    },
    {
      "linkId" : "mr-1-date",
      "text" : "Date  MR 1was administered",
      "type" : "date"
    },
    {
      "linkId" : "yellow-fever-date",
      "text" : "Date  Yellow Fever was administered",
      "type" : "date"
    },
    {
      "linkId" : "men-a-date",
      "prefix" : "IMMZ.C1.DE233",
      "text" : "Date  Men A was administered",
      "type" : "date"
    },
    {
      "linkId" : "mr-2-date",
      "text" : "Date  MR2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "malaria-4-date",
      "prefix" : "IMMZ.C1.DE-Y4",
      "text" : "Date  Malaria 4 was administered",
      "type" : "date"
    },
    {
      "linkId" : "td-1-date",
      "text" : "Date Td 1 vaccine was administered",
      "type" : "date"
    },
    {
      "linkId" : "td-2-date",
      "text" : "Date Td 2 vaccine was administered",
      "type" : "date"
    },
    {
      "linkId" : "td-3-date",
      "text" : "Date Td 3 vaccine was administered",
      "type" : "date"
    },
    {
      "linkId" : "td-4-date",
      "text" : "Date Td 4 vaccine was administered",
      "type" : "date"
    },
    {
      "linkId" : "td-5-date",
      "text" : "Date Td 5 vaccine was administered",
      "type" : "date"
    }]
  },
  {
    "linkId" : "other-preventive-services",
    "text" : "Other preventive services (Vitamin A and LLIN)",
    "type" : "group",
    "item" : [{
      "linkId" : "vitamin-a-1-date",
      "text" : "Date  Vitamin A 1 was administered",
      "type" : "date"
    },
    {
      "linkId" : "vitamin-a-2-date",
      "text" : "Date  Vitamin A 2 was administered",
      "type" : "date"
    },
    {
      "linkId" : "llin-given-date",
      "prefix" : "IMMZ.C1.DE43",
      "text" : "Date LLIN was given",
      "type" : "date"
    }]
  },
  {
    "linkId" : "reporting-details",
    "text" : "Reporting and facility details",
    "type" : "group",
    "item" : [{
      "linkId" : "reporting-state",
      "prefix" : "IMMZ.C1.DE-Y5",
      "text" : "State",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-states-vs"
    },
    {
      "linkId" : "history-comments",
      "prefix" : "IMMZ.C1.DE-Y6",
      "text" : "Comments",
      "type" : "text"
    },
    {
      "linkId" : "reporting-officer-name",
      "prefix" : "IMMZ.C1.DE-Y7",
      "text" : "Name of Reporting Officer",
      "type" : "string"
    },
    {
      "linkId" : "reporting-officer-designation",
      "prefix" : "IMMZ.C1.DE-Y8",
      "text" : "Designation",
      "type" : "string"
    },
    {
      "linkId" : "reporting-officer-signature",
      "prefix" : "IMMZ.C1.DE-Y9",
      "text" : "Signature / attestation (as captured in source form)",
      "type" : "string"
    }]
  }]
}

```
