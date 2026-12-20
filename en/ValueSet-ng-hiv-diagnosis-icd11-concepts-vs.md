# Nigeria HIV ICD-11 Diagnosis Concepts - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: Nigeria HIV ICD-11 Diagnosis Concepts (Experimental) 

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
  "id" : "ng-hiv-diagnosis-icd11-concepts-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-diagnosis-icd11-concepts-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.52"
  }],
  "version" : "0.1.0",
  "name" : "NgHivDiagnosisICD11ConceptsVS",
  "title" : "Nigeria HIV ICD-11 Diagnosis Concepts",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-08-15",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "ICD-11 MMS target concepts used by the Nigeria HIV diagnosis ConceptMap.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://id.who.int/icd/release/11/mms",
      "concept" : [{
        "code" : "1F27.1"
      },
      {
        "code" : "1F2A"
      }]
    }]
  }
}

```
