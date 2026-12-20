# NG HIV Paediatric ART Medications - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Paediatric ART Medications 

 **References** 

* [NG HIV Combined Pharmacy Order Form Questionnaire](Questionnaire-ng-hiv-pharmacy-order-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-paediatric-art-medication-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-paediatric-art-medication-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.85"
  }],
  "version" : "0.1.0",
  "name" : "NgHivPaediatricArtMedicationVS",
  "title" : "NG HIV Paediatric ART Medications",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-28",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Paediatric ART medicine products and strengths listed on the Nigeria Combined Pharmacy Order Form.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-pharmacy-order-cs",
      "concept" : [{
        "code" : "paediatric-abc-3tc-120-60"
      },
      {
        "code" : "paediatric-azt-3tc-60-30"
      },
      {
        "code" : "paediatric-nvp-50-per-5ml"
      },
      {
        "code" : "paediatric-abc-60"
      },
      {
        "code" : "paediatric-lpv-r-100-25"
      },
      {
        "code" : "paediatric-ral-25"
      },
      {
        "code" : "paediatric-azt-10-per-ml"
      },
      {
        "code" : "paediatric-dtg-10"
      },
      {
        "code" : "paediatric-dtg-5"
      },
      {
        "code" : "paediatric-drv-150"
      },
      {
        "code" : "paediatric-drv-75"
      },
      {
        "code" : "paediatric-rtv-25"
      },
      {
        "code" : "paediatric-tdf-3tc-dtg-300-300-50"
      }]
    }]
  }
}

```
