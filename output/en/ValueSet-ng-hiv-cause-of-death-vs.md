# NG HIV Cause of Death - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Cause of Death 

 **References** 

* [NG HIV Care and ART Questionnaire](Questionnaire-ng-hiv-care-art-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-cause-of-death-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-cause-of-death-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.48"
  }],
  "version" : "0.1.0",
  "name" : "NgHivCauseOfDeathVS",
  "title" : "NG HIV Cause of Death",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-27",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Cause-of-death categories used on the Nigeria HIV Care/ART Card.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-care-art-codes-cs",
      "concept" : [{
        "code" : "cause-of-death-1"
      },
      {
        "code" : "cause-of-death-2"
      },
      {
        "code" : "cause-of-death-3"
      },
      {
        "code" : "cause-of-death-4"
      },
      {
        "code" : "cause-of-death-5"
      },
      {
        "code" : "cause-of-death-6"
      },
      {
        "code" : "cause-of-death-7"
      },
      {
        "code" : "cause-of-death-8"
      }]
    }]
  }
}

```
