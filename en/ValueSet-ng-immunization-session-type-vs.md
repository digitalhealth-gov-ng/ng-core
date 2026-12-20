# NG Session Type VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Session Type VS 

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
  "id" : "ng-immunization-session-type-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-immunization-session-type-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.121"
  }],
  "version" : "0.1.0",
  "name" : "NgImmunizationSessionTypeVS",
  "title" : "NG Session Type VS",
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
  "description" : "Type of session for immunization. Could be in a fixed facility, outreach or mobile.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-immunization-session-type-cs"
    }]
  }
}

```
