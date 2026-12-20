# NG HIV Drug Resistance Result - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV Drug Resistance Result 

 **References** 

* [NG HIV Care and ART Questionnaire](Questionnaire-ng-hiv-care-art-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-drug-resistance-result-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-drug-resistance-result-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.53"
  }],
  "version" : "0.1.0",
  "name" : "NgHivDrugResistanceResultVS",
  "title" : "NG HIV Drug Resistance Result",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-27",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Drug-resistance result codes used on the Nigeria HIV Care/ART Card.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-care-art-codes-cs",
      "concept" : [{
        "code" : "drug-resistance-result-1"
      },
      {
        "code" : "drug-resistance-result-2"
      },
      {
        "code" : "drug-resistance-result-3"
      },
      {
        "code" : "drug-resistance-result-4"
      },
      {
        "code" : "drug-resistance-result-5"
      }]
    }]
  }
}

```
