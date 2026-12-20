# Eligibility Request ID CodeSystem - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: Eligibility Request ID CodeSystem 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-eligibility-request-id-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-eligibility-request-id-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.13"
  }],
  "version" : "0.1.0",
  "name" : "NgEligibilityRequestIdCS",
  "title" : "Eligibility Request ID CodeSystem",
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
  "description" : "Local codes to identify the type used for an Eligibility Request identifier.\nIntended for use in CoverageEligibilityRequest.identifier.type.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "ELAPPROVE01",
    "display" : "Eligibility Approved"
  },
  {
    "code" : "ELAPPROVE02",
    "display" : "Eligibility Response ID"
  },
  {
    "code" : "PA-2025-8847",
    "display" : "Preauthorization Approved"
  }]
}

```
