# NG HIV Test Types - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Test Types 

 **References** 

* [NG HIV Care and Treatment Transfer Form Questionnaire](Questionnaire-ng-hiv-transfer-form-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-test-type-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-test-type-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.103"
  }],
  "version" : "0.1.0",
  "name" : "NgHIVTestTypeVS",
  "title" : "NG HIV Test Types",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Nigeria HIV Test Types",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "9836-8",
        "display" : "HIV proviral DNA [Presence] in Blood by Probe with amplification"
      },
      {
        "code" : "89365-1",
        "display" : "HIV 1 and 2 Ab panel - Serum, Plasma or Blood by Rapid immunoassay"
      }]
    }]
  }
}

```
