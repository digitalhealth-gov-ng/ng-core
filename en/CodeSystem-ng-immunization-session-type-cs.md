# NG Immunization Session types CS - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG Immunization Session types CS 

This Code system is referenced in the definition of the following value sets:

* [NG Session Type VS](ValueSet-ng-immunization-session-type-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-immunization-session-type-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-immunization-session-type-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.73"
  }],
  "version" : "0.1.0",
  "name" : "NgImmunizationSessionTypeCS",
  "title" : "NG Immunization Session types CS",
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
  "description" : "Type of session for immunization Could be in a fixed facility, outreach or mobile.",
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
    "code" : "fixed",
    "display" : "Fixed session",
    "definition" : "An immunization session conducted at a static health facility or designated fixed site where routine immunization services are regularly available."
  },
  {
    "code" : "outreach",
    "display" : "Outreach session",
    "definition" : "An immunization session conducted outside of fixed sites, typically within a 5-10 km radius of a health facility, aimed at increasing access for underserved populations."
  },
  {
    "code" : "mobile",
    "display" : "Mobile session",
    "definition" : "An immunization session delivered by a mobile team traveling to hard-to-reach or remote areas beyond the normal outreach distance, often using vehicles or other transport."
  }]
}

```
