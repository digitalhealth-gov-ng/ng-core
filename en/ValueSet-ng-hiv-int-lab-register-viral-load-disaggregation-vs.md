# NG HIV Integrated Laboratory Register Viral-Load Disaggregation - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Integrated Laboratory Register Viral-Load Disaggregation 

 **References** 

* [NG HIV Integrated Laboratory Monitoring Register](StructureDefinition-NgHivIntLabMonitoringRegister.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-int-lab-register-viral-load-disaggregation-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-int-lab-register-viral-load-disaggregation-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.76"
  }],
  "version" : "0.1.0",
  "name" : "NgHivIntLabRegisterViralLoadDisaggregationVS",
  "title" : "NG HIV Integrated Laboratory Register Viral-Load Disaggregation",
  "status" : "active",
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
  "description" : "Sex and age-band disaggregation categories represented by columns A52–A67.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-int-lab-register-cs",
      "concept" : [{
        "code" : "male-under-1"
      },
      {
        "code" : "male-1-4"
      },
      {
        "code" : "male-5-9"
      },
      {
        "code" : "male-10-14"
      },
      {
        "code" : "male-15-19"
      },
      {
        "code" : "male-20-24"
      },
      {
        "code" : "male-25-49"
      },
      {
        "code" : "male-50-plus"
      },
      {
        "code" : "female-under-1"
      },
      {
        "code" : "female-1-4"
      },
      {
        "code" : "female-5-9"
      },
      {
        "code" : "female-10-14"
      },
      {
        "code" : "female-15-19"
      },
      {
        "code" : "female-20-24"
      },
      {
        "code" : "female-25-49"
      },
      {
        "code" : "female-50-plus"
      }]
    }]
  }
}

```
