# NG-Imm Vaccine Route VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG-Imm Vaccine Route VS 

 **References** 

* [NG Immunization Vaccine Administration Questionnaire](Questionnaire-ng-imm-vaccine-admin-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-immunization-route-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-immunization-route-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.120"
  }],
  "version" : "0.1.0",
  "name" : "NGImmunizationRouteVS",
  "title" : "NG-Imm Vaccine Route VS",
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
  "description" : "Vaccine Route",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-imm-route-admin-cs"
    }]
  }
}

```
