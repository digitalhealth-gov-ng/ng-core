# NG HIV EAC Adherence Barriers - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV EAC Adherence Barriers 

 **References** 

* [NG HIV Enhanced Adherence Counselling Form Questionnaire](Questionnaire-ng-hiv-eac-form-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-eac-barriers-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-eac-barriers-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.55"
  }],
  "version" : "0.1.0",
  "name" : "NgHivEacBarriersVS",
  "title" : "NG HIV EAC Adherence Barriers",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-28",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Barriers to ART adherence recorded during Enhanced Adherence Counselling.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-eac-form-cs",
      "concept" : [{
        "code" : "barrier-forgot"
      },
      {
        "code" : "barrier-knowledge-beliefs"
      },
      {
        "code" : "barrier-side-effects"
      },
      {
        "code" : "barrier-physical-illness"
      },
      {
        "code" : "barrier-substance-use"
      },
      {
        "code" : "barrier-depression"
      },
      {
        "code" : "barrier-pill-burden"
      },
      {
        "code" : "barrier-lost-ran-out-of-drugs"
      },
      {
        "code" : "barrier-transport"
      },
      {
        "code" : "barrier-child-refusing"
      },
      {
        "code" : "barrier-scheduling"
      },
      {
        "code" : "barrier-fear-of-disclosure"
      },
      {
        "code" : "barrier-family-partner"
      },
      {
        "code" : "barrier-food-insecurity"
      },
      {
        "code" : "barrier-drug-stock-out"
      },
      {
        "code" : "barrier-long-waiting-time"
      },
      {
        "code" : "barrier-stigma"
      },
      {
        "code" : "barrier-other"
      }]
    }]
  }
}

```
