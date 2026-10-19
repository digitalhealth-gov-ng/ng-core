# NG IMMZ.D.DE12 Route of delivery of the vaccine into the body - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG IMMZ.D.DE12 Route of delivery of the vaccine into the body**

## CodeSystem: NG IMMZ.D.DE12 Route of delivery of the vaccine into the body 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-imm-route-admin-cs | *Version*:0.0.0 |
| Active as of 2026-10-17 | *Computable Name*:NgImmRouteAdminCS |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.16.71 | |

 
Locally defined route of administration. 

 This Code system is referenced in the content logical definition of the following value sets: 

* [NG-Imm Vaccine Route VS](ValueSet-ng-immunization-route-vs.md)



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-imm-route-admin-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-imm-route-admin-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.71"
  }],
  "version" : "0.0.0",
  "name" : "NgImmRouteAdminCS",
  "title" : "NG IMMZ.D.DE12 Route of delivery of the vaccine into the body",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-10-17T23:04:28+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Locally defined route of administration.",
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
    "code" : "oral",
    "display" : "Administered orally, by mouth"
  },
  {
    "code" : "intradermal",
    "display" : "Administered intradermally"
  },
  {
    "code" : "intramuscular",
    "display" : "Administered directly into a muscle"
  },
  {
    "code" : "subcutaneous",
    "display" : "Administered under the skin"
  }]
}

```
