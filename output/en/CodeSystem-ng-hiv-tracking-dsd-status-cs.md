# NG HIV Tracking Register DSD Status Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Tracking Register DSD Status Codes 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Tracking Register DSD Status](ValueSet-ng-hiv-tracking-dsd-status-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-tracking-dsd-status-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-tracking-dsd-status-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.65"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTrackingDsdStatusCS",
  "title" : "NG HIV Tracking Register DSD Status Codes",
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
  "description" : "High-level differentiated-service-delivery status codes printed in T15. The source register spells devolved as 'Devloved'; this artefact uses the intended spelling while preserving code D.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "D",
    "display" : "Devolved"
  },
  {
    "code" : "ND",
    "display" : "Non-devolved"
  },
  {
    "code" : "NE",
    "display" : "Not eligible"
  }]
}

```
