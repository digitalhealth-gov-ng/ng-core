# TB Active TB Diagnosis Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: TB Active TB Diagnosis Codes 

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
  "id" : "ng-tb-active-tb-diagnosis-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-tb-active-tb-diagnosis-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.152"
  }],
  "version" : "0.1.0",
  "name" : "NgTBActiveTBDiagnosisVS",
  "title" : "TB Active TB Diagnosis Codes",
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
  "description" : "A list of codes describing whether the patient is infected with active TB.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "56717001",
        "display" : "Tuberculosis"
      },
      {
        "code" : "11999007",
        "display" : "Inactive tuberculosis"
      },
      {
        "code" : "700272008",
        "display" : "Tuberculosis of respiratory system"
      },
      {
        "code" : "154283005",
        "display" : "Pulmonary tuberculosis"
      }]
    }]
  }
}

```
