# NG Health Status CS - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG Health Status CS 

This Code system is referenced in the definition of the following value sets:

* [NG Sibling Health Status VS](ValueSet-ng-sibling-health-status-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-sibling-health-status-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-sibling-health-status-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.86"
  }],
  "version" : "0.1.0",
  "name" : "NgSiblingHealthStatusCS",
  "title" : "NG Health Status CS",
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
  "description" : "This CodeSystem IMMZ.C.DE30 defines the health of the client's sibling",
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
    "code" : "ALIVE",
    "display" : "Alive",
    "definition" : "Sibling referenced is still alive"
  },
  {
    "code" : "DEAD",
    "display" : "Dead",
    "definition" : "Sibling referenced is dead"
  },
  {
    "code" : "WELL",
    "display" : "well",
    "definition" : "Sibling reference is alive and well"
  },
  {
    "code" : "ILL",
    "display" : "underlying disease",
    "definition" : "Referenced Sibling has an underlying disease"
  }]
}

```
