# TB Eligility Status for TPT Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: TB Eligility Status for TPT Codes 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-tb-tpt-eligibility-status-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-tb-tpt-eligibility-status-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.90"
  }],
  "version" : "0.1.0",
  "name" : "NgTbTPTEligibilityStatusCS",
  "title" : "TB Eligility Status for TPT Codes",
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
  "description" : "Observation codes used for indicating whether the patient is eligible for TPT.",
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
    "code" : "Eligible-For-TPT",
    "display" : "Is Eligible for TPT"
  },
  {
    "code" : "TPT-Reason-Not-Eligible",
    "display" : "Reason Not Eligible for TPT"
  }]
}

```
