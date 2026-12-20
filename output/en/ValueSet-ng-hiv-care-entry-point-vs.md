# NG HIV Care Entry Point - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Care Entry Point 

 **References** 

* [NG HIV National ART Register](StructureDefinition-NgHivArtRegister.md)
* [NG HIV Integrated Laboratory Monitoring Register](StructureDefinition-NgHivIntLabMonitoringRegister.md)
* [NG HIV Care and ART Questionnaire](Questionnaire-ng-hiv-care-art-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-care-entry-point-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-care-entry-point-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.47"
  }],
  "version" : "0.1.0",
  "name" : "NgHivCareEntryPointVS",
  "title" : "NG HIV Care Entry Point",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-27",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Care-entry-point codes used on the Nigeria HIV Care/ART Card.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-care-art-codes-cs",
      "concept" : [{
        "code" : "care-entry-point-1"
      },
      {
        "code" : "care-entry-point-2"
      },
      {
        "code" : "care-entry-point-3"
      },
      {
        "code" : "care-entry-point-4"
      },
      {
        "code" : "care-entry-point-5"
      },
      {
        "code" : "care-entry-point-6"
      },
      {
        "code" : "care-entry-point-7"
      },
      {
        "code" : "care-entry-point-8"
      },
      {
        "code" : "care-entry-point-9"
      }]
    }]
  }
}

```
