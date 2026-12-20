# TB TPT Prophylaxis Type CodeSystem - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: TB TPT Prophylaxis Type CodeSystem 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Local Concepts](ValueSet-ng-hiv-local-concepts.md)
* [TB TPT Prophylaxis Type Valueset](ValueSet-ng-tb-tpt-prophylaxis-type-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-tb-tpt-prophylaxis-type-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-tb-tpt-prophylaxis-type-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.91"
  }],
  "version" : "0.1.0",
  "name" : "NgTbTPTProphylaxisTypeCS",
  "title" : "TB TPT Prophylaxis Type CodeSystem",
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
  "description" : "A list of codes describing the TPT prophylaxis type.",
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
    "code" : "Continuous",
    "display" : "Continuous"
  },
  {
    "code" : "Alternate",
    "display" : "Alternate"
  },
  {
    "code" : "inh",
    "display" : "INH"
  }]
}

```
