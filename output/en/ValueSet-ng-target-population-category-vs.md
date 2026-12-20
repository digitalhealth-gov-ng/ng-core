# NG Target Population Category VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Target Population Category VS 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-target-population-category-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-target-population-category-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.151"
  }],
  "version" : "0.1.0",
  "name" : "NgTargetPopulationCategoryVS",
  "title" : "NG Target Population Category VS",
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
  "description" : "Codes used for representing the patient's target population category",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "76102007",
        "display" : "Male homosexual"
      },
      {
        "code" : "159799000",
        "display" : "Female prostitute"
      },
      {
        "code" : "106540006",
        "display" : "Laborer"
      },
      {
        "code" : "87447002",
        "display" : "Truck and van driver (long-distance transport)"
      },
      {
        "code" : "446654005",
        "display" : "Refugee"
      },
      {
        "code" : "226034001",
        "display" : "Injecting drug user"
      }]
    },
    {
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-target-population-category-cs"
    }]
  }
}

```
