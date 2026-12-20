# NG HIV EAC Given CodeSystem - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV EAC Given CodeSystem 

This Code system is referenced in the definition of the following value sets:

* [NG HIV EAC Given ValueSet](ValueSet-ng-hiv-eac-given-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-eac-given-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-eac-given-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.35"
  }],
  "version" : "0.1.0",
  "name" : "NgHivEACGivenCS",
  "title" : "NG HIV EAC Given CodeSystem",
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
  "description" : "Codes used for representing the Enhanced Adherence Councilling (EAC) given.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 6,
  "concept" : [{
    "code" : "EAC-1",
    "display" : "EAC 1"
  },
  {
    "code" : "EAC-2",
    "display" : "EAC 2"
  },
  {
    "code" : "EAC-3",
    "display" : "EAC 3"
  },
  {
    "code" : "EAC-4",
    "display" : "EAC 4"
  },
  {
    "code" : "EAC-5",
    "display" : "EAC 5"
  },
  {
    "code" : "EAC-6",
    "display" : "EAC 6"
  }]
}

```
