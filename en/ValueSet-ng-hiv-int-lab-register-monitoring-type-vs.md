# NG HIV Integrated Laboratory Register Monitoring Type - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Integrated Laboratory Register Monitoring Type 

 **References** 

* [NG HIV Integrated Laboratory Monitoring Register](StructureDefinition-NgHivIntLabMonitoringRegister.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-int-lab-register-monitoring-type-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-int-lab-register-monitoring-type-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.73"
  }],
  "version" : "0.1.0",
  "name" : "NgHivIntLabRegisterMonitoringTypeVS",
  "title" : "NG HIV Integrated Laboratory Register Monitoring Type",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-07-29",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Routine or targeted viral-load monitoring represented by A43 and A44.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-int-lab-register-cs",
      "concept" : [{
        "code" : "routine"
      },
      {
        "code" : "targeted"
      }]
    }]
  }
}

```
