# NG Patient Education Level Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG Patient Education Level Codes 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Local Concepts](ValueSet-ng-hiv-local-concepts.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-patient-education-level-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-education-level-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.80"
  }],
  "version" : "0.1.0",
  "name" : "NgPatientEducationLevelCS",
  "title" : "NG Patient Education Level Codes",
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
  "description" : "Codes used for indicating the patient's highest qualification.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 6,
  "concept" : [{
    "code" : "No-Education",
    "display" : "No education"
  },
  {
    "code" : "Primary",
    "display" : "Primary"
  },
  {
    "code" : "Secondary",
    "display" : "Secondary"
  },
  {
    "code" : "Tertiary",
    "display" : "Tertiary"
  },
  {
    "code" : "TVET",
    "display" : "TVET"
  },
  {
    "code" : "Other",
    "display" : "Other, specify"
  }]
}

```
