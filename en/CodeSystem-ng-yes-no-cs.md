# Yes/No Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: Yes/No Codes 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Local Concepts](ValueSet-ng-hiv-local-concepts.md)
* [NG Yes/No Codes VS](ValueSet-ng-yes-no-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-yes-no-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-yes-no-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.98"
  }],
  "version" : "0.1.0",
  "name" : "NgYesNoCS",
  "title" : "Yes/No Codes",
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
  "description" : "Yes/No Codes Represented as Boolean.",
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
    "code" : "true",
    "display" : "Yes"
  },
  {
    "code" : "false",
    "display" : "No"
  }]
}

```
