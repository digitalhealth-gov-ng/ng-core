# NG HIV Integrated Laboratory Other Test - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Integrated Laboratory Other Test 

 **References** 

* [NG HIV Integrated Laboratory Monitoring Register](StructureDefinition-NgHivIntLabMonitoringRegister.md)
* [NG HIV Integrated Laboratory Order and Result Form Questionnaire](Questionnaire-ng-hiv-int-lab-form-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-int-lab-other-test-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-int-lab-other-test-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.67"
  }],
  "version" : "0.1.0",
  "name" : "NgHivIntLabOtherTestVS",
  "title" : "NG HIV Integrated Laboratory Other Test",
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
  "description" : "Other fixed laboratory investigations printed on the integrated laboratory form.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-int-lab-form-cs",
      "concept" : [{
        "code" : "other-test-cd4-count"
      },
      {
        "code" : "other-test-cd4-percentage"
      },
      {
        "code" : "other-test-cd4-lfa"
      },
      {
        "code" : "other-test-tb-lf-lam"
      },
      {
        "code" : "other-test-serum-crag"
      },
      {
        "code" : "other-test-csf-crag"
      },
      {
        "code" : "other-test-csf-mcs"
      },
      {
        "code" : "other-test-hbsag"
      },
      {
        "code" : "other-test-hcv-antibody"
      },
      {
        "code" : "other-test-hbv-viral-load"
      },
      {
        "code" : "other-test-hcv-viral-load"
      },
      {
        "code" : "other-test-syphilis"
      },
      {
        "code" : "other-test-hpv"
      },
      {
        "code" : "other-test-cytology"
      },
      {
        "code" : "other-test-random-glucose"
      },
      {
        "code" : "other-test-naat"
      },
      {
        "code" : "other-test-urinalysis"
      }]
    }]
  }
}

```
