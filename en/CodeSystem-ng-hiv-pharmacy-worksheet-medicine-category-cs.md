# NG HIV Pharmacy Worksheet Medicine Categories - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Pharmacy Worksheet Medicine Categories 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Pharmacy Worksheet Medicine Category](ValueSet-ng-hiv-pharmacy-worksheet-medicine-category-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-pharmacy-worksheet-medicine-category-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-pharmacy-worksheet-medicine-category-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.49"
  }],
  "version" : "0.1.0",
  "name" : "NgHivPharmacyWorksheetMedicineCategoryCS",
  "title" : "NG HIV Pharmacy Worksheet Medicine Categories",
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
  "description" : "Medicine-section categories printed on the revised Pharmacy Daily Worksheet.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 6,
  "concept" : [{
    "code" : "adult-art",
    "display" : "Adult ART"
  },
  {
    "code" : "paediatric-art",
    "display" : "Paediatric ART"
  },
  {
    "code" : "ctx-prophylaxis",
    "display" : "Co-trimoxazole prophylaxis"
  },
  {
    "code" : "tb-preventive-therapy",
    "display" : "TB preventive therapy"
  },
  {
    "code" : "anti-infective",
    "display" : "Anti-infective, including STI treatment"
  },
  {
    "code" : "advanced-hiv-disease",
    "display" : "Advanced HIV disease treatment"
  }]
}

```
