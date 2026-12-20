# NG HIV Tracking Register Attempt Stages - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Tracking Register Attempt Stages 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Tracking Register Attempt Stage](ValueSet-ng-hiv-tracking-attempt-stage-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-tracking-attempt-stage-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-tracking-attempt-stage-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.61"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTrackingAttemptStageCS",
  "title" : "NG HIV Tracking Register Attempt Stages",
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
  "description" : "The four numbered tracking attempts and the final attempt at the end of the tracking period represented by columns T19–T23.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "1",
    "display" : "First tracking attempt"
  },
  {
    "code" : "2",
    "display" : "Second tracking attempt"
  },
  {
    "code" : "3",
    "display" : "Third tracking attempt"
  },
  {
    "code" : "4",
    "display" : "Fourth tracking attempt"
  },
  {
    "code" : "end",
    "display" : "Final attempt at the end of the tracking period"
  }]
}

```
