# NG HIV Adult ART Medications - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Adult ART Medications 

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
  "id" : "ng-hiv-adult-art-medication-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-adult-art-medication-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.21"
  }],
  "version" : "0.1.0",
  "name" : "NgHivAdultArtMedicationVS",
  "title" : "NG HIV Adult ART Medications",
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
  "description" : "Adult ART medicine products and strengths listed on the Nigeria Combined Pharmacy Order Form.",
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
        "code" : "adult-tdf-3tc-dtg-300-300-50"
      },
      {
        "code" : "adult-tdf-3tc-efv-300-300-400"
      },
      {
        "code" : "adult-taf-ftc-dtg-25-200-50"
      },
      {
        "code" : "adult-taf-3tc-dtg-25-300-50"
      },
      {
        "code" : "adult-abc-3tc-600-300"
      },
      {
        "code" : "adult-azt-3tc-300-150"
      },
      {
        "code" : "adult-tdf-3tc-300-300"
      },
      {
        "code" : "adult-azt-300"
      },
      {
        "code" : "adult-atv-r-300-100"
      },
      {
        "code" : "adult-3tc-150"
      },
      {
        "code" : "adult-drv-600"
      },
      {
        "code" : "adult-rtv-100"
      },
      {
        "code" : "adult-drv-r-400-50"
      },
      {
        "code" : "adult-dtg-50"
      }]
    }]
  }
}

```
