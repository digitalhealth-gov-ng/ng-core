# NG HIV Positive Tracking Care Plan Activivity Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Positive Tracking Care Plan Activivity Codes 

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
  "id" : "ng-hiv-tracking-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-tracking-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.112"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTrackingVS",
  "title" : "NG HIV Positive Tracking Care Plan Activivity Codes",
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
  "description" : "Codes used for representing activity in the Care Plan.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-positive-tracking-cs"
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "410524007",
        "display" : "Was not started"
      }]
    },
    {
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "67723-7",
        "display" : "Date of health-related event"
      },
      {
        "code" : "63939-3",
        "display" : "End date of treatment or therapy"
      }]
    }]
  }
}

```
