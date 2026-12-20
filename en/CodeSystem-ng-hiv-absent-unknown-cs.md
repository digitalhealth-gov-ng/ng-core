# HIV Absent or Unknown CodeSystem - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: HIV Absent or Unknown CodeSystem 

This Code system is referenced in the definition of the following value sets:

* [NG Yes/No Codes VS](ValueSet-ng-yes-no-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-absent-unknown-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-absent-unknown-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.16"
  }],
  "version" : "0.1.0",
  "name" : "NgHivAbsentUnknownCS",
  "title" : "HIV Absent or Unknown CodeSystem",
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
  "description" : "Codes used for indicating when a value is absent or unknown.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "Absent-or-unknown",
    "display" : "Absent or unknown",
    "definition" : "When the value is not available at the time of the event"
  },
  {
    "code" : "Not-Applicable",
    "display" : "Not Applicable",
    "definition" : "The value is not applicable for one or more reasons that are captured by the clinician"
  }]
}

```
