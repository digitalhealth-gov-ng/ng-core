# TB Diagnostic Test Result Codes ValueSet - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: TB Diagnostic Test Result Codes ValueSet 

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
  "id" : "ng-tb-diagnostic-test-result-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-tb-diagnostic-test-result-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.153"
  }],
  "version" : "0.1.0",
  "name" : "NgTBDiagnosticTestResultVS",
  "title" : "TB Diagnostic Test Result Codes ValueSet",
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
  "description" : "A list of codes describing a TB diagnostic test result.",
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
        "code" : "LA6577-6",
        "display" : "Negative"
      },
      {
        "code" : "LA6576-8",
        "display" : "Positive"
      },
      {
        "code" : "LA11884-6",
        "display" : "Indeterminate"
      }]
    }]
  }
}

```
