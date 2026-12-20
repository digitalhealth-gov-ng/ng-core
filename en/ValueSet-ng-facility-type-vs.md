# NG HealthFacility Type VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HealthFacility Type VS 

 **References** 

* [NG Location](StructureDefinition-ng-location.md)
* [NG Immunization Facility Registration Questionnaire](Questionnaire-ng-imm-facility-reg-questionnaire.md)
* [NG Immunization Vaccine Administration Questionnaire](Questionnaire-ng-imm-vaccine-admin-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-facility-type-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-facility-type-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.19"
  }],
  "version" : "0.1.0",
  "name" : "NgFacilityTypeVS",
  "title" : "NG HealthFacility Type VS",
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
  "description" : "Classification of Nigerian health facilities",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs"
    }]
  }
}

```
