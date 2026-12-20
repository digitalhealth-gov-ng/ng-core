# TB Month Ordinal Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: TB Month Ordinal Codes 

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
  "id" : "ng-tb-month-ordinals-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-tb-month-ordinals-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.154"
  }],
  "version" : "0.1.0",
  "name" : "NgTbMonthOrdinalsVS",
  "title" : "TB Month Ordinal Codes",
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
  "description" : "A list of codes indicating the month ordinals.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "255216001",
        "display" : "First"
      },
      {
        "code" : "81170007",
        "display" : "Second"
      },
      {
        "code" : "70905002",
        "display" : "Third"
      },
      {
        "code" : "29970001",
        "display" : "Fourth"
      },
      {
        "code" : "32088001",
        "display" : "Fifth"
      },
      {
        "code" : "53046009",
        "display" : "Sixth"
      }]
    }]
  }
}

```
