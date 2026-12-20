# NG Provider Organization Types - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Provider Organization Types 

 **References** 

* [NG Provider Organization](StructureDefinition-ng-provider-organization.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-provider-org-type-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-provider-org-type-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.138"
  }],
  "version" : "0.1.0",
  "name" : "NgProviderOrgTypeVS",
  "title" : "NG Provider Organization Types",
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
  "description" : "Organization types for healthcare providers",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/organization-type",
      "version" : "3.0.0",
      "concept" : [{
        "code" : "prov",
        "display" : "Healthcare Provider"
      }]
    }]
  }
}

```
