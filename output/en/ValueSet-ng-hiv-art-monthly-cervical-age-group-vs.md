# NG HIV ART Monthly Cervical Screening Age Groups - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV ART Monthly Cervical Screening Age Groups 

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
  "id" : "ng-hiv-art-monthly-cervical-age-group-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-art-monthly-cervical-age-group-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.25"
  }],
  "version" : "0.1.0",
  "name" : "NgHivArtMonthlyCervicalAgeGroupVS",
  "title" : "NG HIV ART Monthly Cervical Screening Age Groups",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-29",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Age groups used for cervical screening and treatment.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-art-monthly-summary-cs",
      "concept" : [{
        "code" : "cervical-age-15-19"
      },
      {
        "code" : "cervical-age-20-24"
      },
      {
        "code" : "cervical-age-25-29"
      },
      {
        "code" : "cervical-age-30-34"
      },
      {
        "code" : "cervical-age-35-39"
      },
      {
        "code" : "cervical-age-40-44"
      },
      {
        "code" : "cervical-age-45-49"
      },
      {
        "code" : "cervical-age-50-plus"
      }]
    }]
  }
}

```
