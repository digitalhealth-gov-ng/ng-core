# NG HIV Pharmacy Worksheet HEI ARV Prophylaxis Regimens - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Pharmacy Worksheet HEI ARV Prophylaxis Regimens 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Pharmacy Worksheet HEI ARV Prophylaxis Regimen](ValueSet-ng-hiv-pharmacy-worksheet-arv-prophylaxis-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-pharmacy-worksheet-arv-prophylaxis-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-pharmacy-worksheet-arv-prophylaxis-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.47"
  }],
  "version" : "0.1.0",
  "name" : "NgHivPharmacyWorksheetArvProphylaxisCS",
  "title" : "NG HIV Pharmacy Worksheet HEI ARV Prophylaxis Regimens",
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
  "description" : "ARV prophylaxis codes printed in W17 for HIV-exposed infants.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "1",
    "display" : "Nevirapine",
    "definition" : "NVP."
  },
  {
    "code" : "2",
    "display" : "Zidovudine plus Nevirapine",
    "definition" : "AZT + NVP."
  },
  {
    "code" : "3",
    "display" : "Zidovudine plus Lamivudine plus Nevirapine or Raltegravir",
    "definition" : "AZT + 3TC + NVP/RAL, preserving the source worksheet expression."
  }]
}

```
