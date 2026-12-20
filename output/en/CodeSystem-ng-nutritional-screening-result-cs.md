# Nutritional Screening Result Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: Nutritional Screening Result Codes 

This Code system is referenced in the definition of the following value sets:

* [Nutritional Screening Result](ValueSet-ng-nutritional-screening-result-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-nutritional-screening-result-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-nutritional-screening-result-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.76"
  }],
  "version" : "0.1.0",
  "name" : "NgNutritionalScreeningResultCS",
  "title" : "Nutritional Screening Result Codes",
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
  "description" : "Codes used for representing the patient's nutritional screening result.",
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
    "code" : "Normal",
    "display" : "Normal"
  },
  {
    "code" : "Undernourished",
    "display" : "Undernourished"
  },
  {
    "code" : "Over-weight",
    "display" : "Over weight"
  }]
}

```
