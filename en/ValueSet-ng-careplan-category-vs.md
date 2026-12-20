# NG CarePlan Category VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG CarePlan Category VS 

 **References** 

* [NG CarePlan](StructureDefinition-ng-care-plan.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-careplan-category-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-careplan-category-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.10"
  }],
  "version" : "0.1.0",
  "name" : "NgCareplanCategoryVS",
  "title" : "NG CarePlan Category VS",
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
  "description" : "ValueSet for CarePlan.category (demo).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-careplan-category-cs"
    }]
  }
}

```
