# Enhanced Adherence Counselling - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: Enhanced Adherence Counselling 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Local Concepts](ValueSet-ng-hiv-local-concepts.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-enhanced-adherence-counselling-status-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-enhanced-adherence-counselling-status-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.39"
  }],
  "version" : "0.1.0",
  "name" : "NgHivEnhancedAdherenceCounsellingCS",
  "title" : "Enhanced Adherence Counselling",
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
  "description" : "Code used for indicating a proprietary enhanced adherence counselling",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "eac",
    "display" : "Enhanced Adherence Counselling"
  }]
}

```
