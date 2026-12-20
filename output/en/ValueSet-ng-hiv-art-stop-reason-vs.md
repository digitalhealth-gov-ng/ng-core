# NG HIV ART Stop Reason - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV ART Stop Reason 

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
  "id" : "ng-hiv-art-stop-reason-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-art-stop-reason-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.44"
  }],
  "version" : "0.1.0",
  "name" : "NgHivArtStopReasonVS",
  "title" : "NG HIV ART Stop Reason",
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
  "description" : "Reasons for stopping or interrupting ART used on the Nigeria HIV Care/ART Card.",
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
        "code" : "art-stop-reason-1"
      },
      {
        "code" : "art-stop-reason-2"
      },
      {
        "code" : "art-stop-reason-3"
      },
      {
        "code" : "art-stop-reason-4"
      },
      {
        "code" : "art-stop-reason-5"
      },
      {
        "code" : "art-stop-reason-6"
      },
      {
        "code" : "art-stop-reason-7"
      },
      {
        "code" : "art-stop-reason-8"
      },
      {
        "code" : "art-stop-reason-9"
      },
      {
        "code" : "art-stop-reason-10"
      }]
    }]
  }
}

```
