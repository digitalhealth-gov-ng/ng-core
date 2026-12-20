# NG HIV ART Monthly Summary Indicators - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV ART Monthly Summary Indicators 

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
  "id" : "ng-hiv-art-monthly-indicator-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-art-monthly-indicator-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.32"
  }],
  "version" : "0.1.0",
  "name" : "NgHivArtMonthlyIndicatorVS",
  "title" : "NG HIV ART Monthly Summary Indicators",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-07-29",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "The 24 ART monthly summary indicators.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-art-monthly-summary-cs",
      "concept" : [{
        "code" : "ART1"
      },
      {
        "code" : "ART2"
      },
      {
        "code" : "ART3"
      },
      {
        "code" : "ART4"
      },
      {
        "code" : "ART5"
      },
      {
        "code" : "ART6"
      },
      {
        "code" : "ART7"
      },
      {
        "code" : "ART8"
      },
      {
        "code" : "ART9"
      },
      {
        "code" : "ART10"
      },
      {
        "code" : "ART11"
      },
      {
        "code" : "ART12"
      },
      {
        "code" : "ART13"
      },
      {
        "code" : "ART14"
      },
      {
        "code" : "ART15"
      },
      {
        "code" : "ART16"
      },
      {
        "code" : "ART17"
      },
      {
        "code" : "ART18"
      },
      {
        "code" : "ART19"
      },
      {
        "code" : "ART20"
      },
      {
        "code" : "ART21"
      },
      {
        "code" : "ART22"
      },
      {
        "code" : "ART23"
      },
      {
        "code" : "ART24"
      }]
    }]
  }
}

```
