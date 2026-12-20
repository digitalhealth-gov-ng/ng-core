# NG HIV Targeted Indication Viral Load - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Targeted Indication Viral Load 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Viral Load Indication](ValueSet-ng-hiv-vl-indication-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-targeted-indication-viral-load-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-targeted-indication-viral-load-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.60"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTargetedIndicationViralLoadCS",
  "title" : "NG HIV Targeted Indication Viral Load",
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
  "description" : "Codes used for representing targeted indication for viral load.",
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
    "code" : "Suspected-ART-Failure",
    "display" : "Suspected ART Failure"
  },
  {
    "code" : "Repeat-or-confirmatory-VL-Initial-VL-greater-than-1000",
    "display" : "Repeat or confirmatory VL Initial Viral load greater than 1000"
  }]
}

```
