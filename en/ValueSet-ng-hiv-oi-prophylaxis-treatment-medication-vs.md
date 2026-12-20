# NG HIV OI Prophylaxis and Treatment Medications - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV OI Prophylaxis and Treatment Medications 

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
  "id" : "ng-hiv-oi-prophylaxis-treatment-medication-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-oi-prophylaxis-treatment-medication-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.84"
  }],
  "version" : "0.1.0",
  "name" : "NgHivOiProphylaxisTreatmentMedicationVS",
  "title" : "NG HIV OI Prophylaxis and Treatment Medications",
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
  "description" : "Medicines for opportunistic-infection prophylaxis or treatment listed on the Nigeria Combined Pharmacy Order Form.",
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
        "code" : "oi-cotrimoxazole-120"
      },
      {
        "code" : "oi-cotrimoxazole-960"
      },
      {
        "code" : "oi-fluconazole"
      },
      {
        "code" : "oi-flucytosine-500"
      },
      {
        "code" : "oi-cotrimoxazole-inh-pyridoxine-960-300-25"
      },
      {
        "code" : "oi-nystatin"
      },
      {
        "code" : "oi-liposomal-amphotericin-b-50"
      }]
    }]
  }
}

```
