# NG HIV EAC Intervention Tools - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV EAC Intervention Tools 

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
  "id" : "ng-hiv-eac-intervention-tools-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-eac-intervention-tools-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.58"
  }],
  "version" : "0.1.0",
  "name" : "NgHivEacInterventionToolsVS",
  "title" : "NG HIV EAC Intervention Tools",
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
  "description" : "Tools used to support ART adherence during Enhanced Adherence Counselling.",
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
        "code" : "tool-pill-box"
      },
      {
        "code" : "tool-calendar"
      },
      {
        "code" : "tool-incentive-calendar-paediatric"
      },
      {
        "code" : "tool-arv-swallowing-instruction"
      },
      {
        "code" : "tool-written-instructions"
      },
      {
        "code" : "tool-phone-call-sms"
      },
      {
        "code" : "tool-alarms"
      },
      {
        "code" : "tool-other"
      }]
    }]
  }
}

```
