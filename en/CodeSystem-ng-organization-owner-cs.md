# NG Location Owner CS - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG Location Owner CS 

This Code system is referenced in the definition of the following value sets:

* [NG Location Owner](ValueSet-ng-organization-owner-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-organization-owner-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-organization-owner-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.79"
  }],
  "version" : "0.1.0",
  "name" : "NgOrganizationOwnerCS",
  "title" : "NG Location Owner CS",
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
  "description" : "This CodeSystem defines Immunization Location Owner.",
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
    "code" : "public",
    "display" : "Public Health Institution Location"
  },
  {
    "code" : "private",
    "display" : "Private Health Institution Location"
  },
  {
    "code" : "faith-based",
    "display" : "Faith-based Institution Locations such as churches, musques, and traditional homes"
  }]
}

```
