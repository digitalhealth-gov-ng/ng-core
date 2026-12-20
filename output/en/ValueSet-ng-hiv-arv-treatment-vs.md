# NG HIV - ARV Drugs - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV - ARV Drugs 

 **References** 

* [NG HIV Care and Treatment Transfer Form Questionnaire](Questionnaire-ng-hiv-transfer-form-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-arv-treatment-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-arv-treatment-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.46"
  }],
  "version" : "0.1.0",
  "name" : "NgHivARVTreatmentVS",
  "title" : "NG HIV - ARV Drugs",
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
  "description" : "A list of codes describing the ARV Drugs.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "874950001",
        "display" : "Product containing only efavirenz and lamivudine and tenofovir (medicinal product)"
      },
      {
        "code" : "324859007",
        "display" : "Lamivudine- and zidovudine-containing product"
      },
      {
        "code" : "776467001",
        "display" : "Lamivudine and nevirapine and zidovudine only product"
      },
      {
        "code" : "787163007",
        "display" : "Dolutegravir- and lamivudine-containing product"
      },
      {
        "code" : "413381000",
        "display" : "Abacavir- and lamivudine-containing product"
      },
      {
        "code" : "387472004",
        "display" : "Isoniazid"
      },
      {
        "code" : "387174006",
        "display" : "Fluconazole"
      },
      {
        "code" : "772196006",
        "display" : "Abacavir and dolutegravir and lamivudine only product"
      },
      {
        "code" : "714769003",
        "display" : "Abacavir- and dolutegravir- and lamivudine-containing product"
      }]
    },
    {
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-arv-treatment-cs"
    }]
  }
}

```
