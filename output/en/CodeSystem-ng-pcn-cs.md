# NG Practitioner Identifier PCN CodeSystem - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG Practitioner Identifier PCN CodeSystem 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-pcn-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pcn-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.82"
  }],
  "version" : "0.1.0",
  "name" : "NgPcnCS",
  "title" : "NG Practitioner Identifier PCN CodeSystem",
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
  "description" : "This CodeSystem defines placeholder codes to manage Pharmcists' identifiers in Nigeria validated at  https://pcn.gov.ng/practice-number.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "hierarchyMeaning" : "grouped-by",
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "PCN-45231",
    "display" : "1"
  },
  {
    "code" : "PCN-12345",
    "display" : "2"
  }]
}

```
