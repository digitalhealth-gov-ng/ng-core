# Nutritional Suppliments Provided Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: Nutritional Suppliments Provided Codes 

This Code system is referenced in the definition of the following value sets:

* [Nutritional Suppliments Provided](ValueSet-ng-nutritional-suppliments-provided-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-nutritional-suppliments-provided-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-nutritional-suppliments-provided-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.77"
  }],
  "version" : "0.1.0",
  "name" : "NgNutritionalSupplimentsProvidedCS",
  "title" : "Nutritional Suppliments Provided Codes",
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
  "description" : "Code used for representing the patient's nutritional suppliments provided.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "RUTF",
    "display" : "Ready-to-Use Therapeutic Food"
  },
  {
    "code" : "RUSF",
    "display" : "Ready-to-Use Supplementary Food"
  }]
}

```
