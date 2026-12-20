# NG Pregnancy Status VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Pregnancy Status VS 

 **References** 

* [NG HIV National ART Register](StructureDefinition-NgHivArtRegister.md)
* [NG Composite Observation](StructureDefinition-ng-observation.md)
* [NG Pregnancy Status Observation](StructureDefinition-ng-observation-pregnancy-status.md)
* [NG HIV Care and Treatment Transfer Form Questionnaire](Questionnaire-ng-hiv-transfer-form-questionnaire.md)
* [NG Immunization Client Registration Questionnaire](Questionnaire-ng-imm-client-reg-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-pregnancy-status-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-pregnancy-status-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.136"
  }],
  "version" : "0.1.0",
  "name" : "NgPregnancyStatusVS",
  "title" : "NG Pregnancy Status VS",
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
  "description" : "The outcome of the Pregnancy. Pregnancy status codes value set. ",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pregnancy-status-cs"
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "77386006",
        "display" : "Pregnant"
      },
      {
        "code" : "60001007",
        "display" : "Not pregnant"
      },
      {
        "code" : "152231000119106",
        "display" : "Pregnancy not yet confirmed"
      },
      {
        "code" : "146799005",
        "display" : "Possible pregnancy"
      }]
    }]
  }
}

```
