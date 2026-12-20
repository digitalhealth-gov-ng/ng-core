# Nutritional Status - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: Nutritional Status 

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
  "id" : "ng-nutritional-status-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-nutritional-status-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.126"
  }],
  "version" : "0.1.0",
  "name" : "NgNutritionalStatusVS",
  "title" : "Nutritional Status",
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
  "description" : "Nutritional Status",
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
        "code" : "255604002",
        "display" : "Mild"
      },
      {
        "code" : "6736007",
        "display" : "Moderate severity"
      },
      {
        "code" : "24484000",
        "display" : "Severe"
      },
      {
        "code" : "17621005",
        "display" : "Normal"
      },
      {
        "code" : "238131007",
        "display" : "Overweight"
      },
      {
        "code" : "414915002",
        "display" : "Obese"
      }]
    }]
  }
}

```
