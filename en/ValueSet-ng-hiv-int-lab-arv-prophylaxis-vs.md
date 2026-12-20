# NG HIV Integrated Laboratory ARV Prophylaxis - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Integrated Laboratory ARV Prophylaxis 

 **References** 

* [NG HIV Integrated Laboratory Order and Result Form Questionnaire](Questionnaire-ng-hiv-int-lab-form-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-int-lab-arv-prophylaxis-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-int-lab-arv-prophylaxis-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.62"
  }],
  "version" : "0.1.0",
  "name" : "NgHivIntLabArvProphylaxisVS",
  "title" : "NG HIV Integrated Laboratory ARV Prophylaxis",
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
  "description" : "ARV prophylaxis options printed on the integrated laboratory form.",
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
        "code" : "arv-prophylaxis-azt-nvp"
      },
      {
        "code" : "arv-prophylaxis-nvp"
      },
      {
        "code" : "arv-prophylaxis-azt-3tc-nvp-ral"
      },
      {
        "code" : "arv-prophylaxis-other"
      },
      {
        "code" : "arv-prophylaxis-none"
      }]
    }]
  }
}

```
