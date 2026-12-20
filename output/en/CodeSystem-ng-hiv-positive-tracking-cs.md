# NG HIV Positive Tracking - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Positive Tracking 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Local Concepts](ValueSet-ng-hiv-local-concepts.md)
* [NG HIV Positive Tracking Care Plan Activivity Codes](ValueSet-ng-hiv-tracking-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-positive-tracking-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-positive-tracking-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.52"
  }],
  "version" : "0.1.0",
  "name" : "NgHivPositiveTrackingCS",
  "title" : "NG HIV Positive Tracking",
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
  "description" : "Codes used for representing HIV positive tracking.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 4,
  "concept" : [{
    "code" : "Started-ART",
    "display" : "Started ART"
  },
  {
    "code" : "Not-Started",
    "display" : "ART Not Started"
  },
  {
    "code" : "Final-Outcome",
    "display" : "Final Outcome"
  },
  {
    "code" : "Linked-To-Care",
    "display" : "Linked to care and treatment"
  }]
}

```
