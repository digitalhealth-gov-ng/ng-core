# Pregnancy EDD Method - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: Pregnancy EDD Method 

 **References** 

* [NG Pregnancy EDD Observation](StructureDefinition-ng-observation-pregnancy-edd.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-pregnancy-expected-delivery-date-method-vs",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset|4.0.2"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-pregnancy-expected-delivery-date-method-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.133"
  }],
  "version" : "0.1.0",
  "name" : "NgPregnancyExpectedDeliveryDateMethodVS",
  "title" : "Pregnancy EDD Method",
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
  "description" : "Expected Delivery Date Method",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "11778-8",
        "display" : "Delivery date Estimated"
      },
      {
        "code" : "11779-6",
        "display" : "Delivery date Estimated from last menstrual period"
      },
      {
        "code" : "11780-4",
        "display" : "Delivery date Estimated from ovulation date"
      }]
    }]
  }
}

```
