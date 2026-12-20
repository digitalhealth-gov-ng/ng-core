# Catch-up Vaccination - Nigeria Core - FHIR Implementation Guide v0.1.0

## Extension: Catch-up Vaccination 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [NG Immunization](StructureDefinition-ng-immunization.md)
* Examples for this Extension: [Bundle/NgCatchupVaccinationBundle01](Bundle-NgCatchupVaccinationBundle01.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ng.gov.digitalhealth.fhir-ig|current/StructureDefinition/StructureDefinition-ng-catchup-vaccination.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ng-catchup-vaccination.csv), [Excel](../StructureDefinition-ng-catchup-vaccination.xlsx), [Schematron](../StructureDefinition-ng-catchup-vaccination.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ng-catchup-vaccination",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-catchup-vaccination",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.42.81"
  }],
  "version" : "0.1.0",
  "name" : "NgCatchupVaccination",
  "title" : "Catch-up Vaccination",
  "status" : "draft",
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Indicates whether the vaccine administration is part of a catch-up vaccination activity.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Immunization"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Catch-up Vaccination",
      "definition" : "Indicates whether the vaccine administration is part of a catch-up vaccination activity."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-catchup-vaccination"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "boolean"
      }]
    }]
  }
}

```
