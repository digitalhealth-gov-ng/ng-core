# NG Patient Education Level - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Patient Education Level 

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
  "id" : "ng-patient-education-level-value-set",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-patient-education-level-value-set",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.129"
  }],
  "version" : "0.1.0",
  "name" : "NgPatientEducationLevelValueSet",
  "title" : "NG Patient Education Level",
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
  "description" : "Codes used for indicating the patient's highest qualification.",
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
        "code" : "LA35-1",
        "display" : "No schooling"
      },
      {
        "code" : "LA32466-7",
        "display" : "Primary school education"
      },
      {
        "code" : "LA32467-5",
        "display" : "High school education"
      },
      {
        "code" : "LA15568-1",
        "display" : "Graduated from a college or university"
      },
      {
        "code" : "LA39-3",
        "display" : "Technical or trade school"
      },
      {
        "code" : "LA46-8",
        "display" : "Other"
      }]
    }]
  }
}

```
