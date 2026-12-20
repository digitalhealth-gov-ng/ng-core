# NG HIV Tracking Register Tracking Modes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Tracking Register Tracking Modes 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Tracking Register Tracking Mode](ValueSet-ng-hiv-tracking-mode-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-tracking-mode-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-tracking-mode-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.66"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTrackingModeCS",
  "title" : "NG HIV Tracking Register Tracking Modes",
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
  "description" : "Tracking modes printed for T19–T23.",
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
    "code" : "PH",
    "display" : "Phone call"
  },
  {
    "code" : "HV",
    "display" : "Home visit"
  }]
}

```
