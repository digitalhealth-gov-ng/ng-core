# NG HIV Status Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Status Codes 

 **References** 

* [NG Composite Observation](StructureDefinition-ng-observation.md)
* [NG Immunization Client Registration Questionnaire](Questionnaire-ng-imm-client-reg-questionnaire.md)
* [NG Immunization Client History Update Questionnaire](Questionnaire-ng-imm-client-update-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-status-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-status-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.99"
  }],
  "version" : "0.1.0",
  "name" : "NgHivStatusVS",
  "title" : "NG HIV Status Codes",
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
  "description" : "A list of codes describing the patient's HIV status.",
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
        "code" : "94652-5",
        "display" : "Known exposure date"
      },
      {
        "code" : "LA6577-6",
        "display" : "Negative"
      },
      {
        "code" : "LA29947-1",
        "display" : "Carrier status unknown"
      },
      {
        "code" : "77978-5",
        "display" : "Patient died from illness of interest"
      }]
    },
    {
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-status-cs"
    }]
  }
}

```
