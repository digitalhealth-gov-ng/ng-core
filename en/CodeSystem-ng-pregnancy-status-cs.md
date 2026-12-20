# NG Client Pregnancy Status CS - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG Client Pregnancy Status CS 

This Code system is referenced in the definition of the following value sets:

* [NG Pregnancy Status VS](ValueSet-ng-pregnancy-status-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-pregnancy-status-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pregnancy-status-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.83"
  }],
  "version" : "0.1.0",
  "name" : "NgPregnancyStatusCS",
  "title" : "NG Client Pregnancy Status CS",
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
  "description" : "This CodeSystem defines list of options for Pregnancy status of a Client",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : false,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "pregnant",
    "display" : "Pregnant",
    "definition" : "The Client's pregnancy status is positive"
  },
  {
    "code" : "notpregnant",
    "display" : "Not Pregnant",
    "definition" : "The Client's pregnancy status is negative"
  },
  {
    "code" : "unknown",
    "display" : "Not known",
    "definition" : "The Client does not know their Pregnancy status"
  }]
}

```
