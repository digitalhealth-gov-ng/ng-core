# NG HIV Regimen Substitution or Switch Reason - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Regimen Substitution or Switch Reason 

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
  "id" : "ng-hiv-regimen-change-reason-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-regimen-change-reason-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.97"
  }],
  "version" : "0.1.0",
  "name" : "NgHivRegimenChangeReasonVS",
  "title" : "NG HIV Regimen Substitution or Switch Reason",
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
  "description" : "Reasons for ART regimen substitution or switch used on the Nigeria HIV Care/ART Card.",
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
        "code" : "regimen-change-reason-1"
      },
      {
        "code" : "regimen-change-reason-2"
      },
      {
        "code" : "regimen-change-reason-3"
      },
      {
        "code" : "regimen-change-reason-4"
      },
      {
        "code" : "regimen-change-reason-5"
      },
      {
        "code" : "regimen-change-reason-6"
      },
      {
        "code" : "regimen-change-reason-7"
      },
      {
        "code" : "regimen-change-reason-8"
      },
      {
        "code" : "regimen-change-reason-9"
      },
      {
        "code" : "regimen-change-reason-10"
      }]
    }]
  }
}

```
