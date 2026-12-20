# NG HIV Tracking Register DSD Model Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Tracking Register DSD Model Codes 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Tracking Register DSD Model](ValueSet-ng-hiv-tracking-dsd-model-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-tracking-dsd-model-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-tracking-dsd-model-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.64"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTrackingDsdModelCS",
  "title" : "NG HIV Tracking Register DSD Model Codes",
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
  "description" : "High-level DSD model codes printed in T15.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "FBM",
    "display" : "Facility-based model"
  },
  {
    "code" : "CBM",
    "display" : "Community-based model"
  }]
}

```
