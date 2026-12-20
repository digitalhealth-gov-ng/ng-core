# NG HIV Test Results - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Test Results 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-test-result-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-test-result-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.102"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTestResultVS",
  "title" : "NG HIV Test Results",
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
  "description" : "Codes used for representing a patient HIV test results.",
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
        "code" : "LA15256-3",
        "display" : "Nonreactive"
      },
      {
        "code" : "LA20963-7",
        "display" : "Positive for HIV 1"
      },
      {
        "code" : "LA20964-5",
        "display" : "Positive for HIV 2"
      },
      {
        "code" : "LA11884-6",
        "display" : "Indeterminate"
      }]
    }]
  }
}

```
