# TB TPT Prophylaxis Codes For Medication Requests ValueSet - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: TB TPT Prophylaxis Codes For Medication Requests ValueSet 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-tb-tpt-prophylaxis-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-tb-tpt-prophylaxis-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.161"
  }],
  "version" : "0.1.0",
  "name" : "NgTbTPTProphylaxisVS",
  "title" : "TB TPT Prophylaxis Codes For Medication Requests ValueSet",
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
  "description" : "A list of codes describing the different codes used during a request for TPT medication.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "18934-0",
        "display" : "Isoniazid [Susceptibility]"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "346670008",
        "display" : "Product containing isoniazid and rifampicin (medicinal product)"
      },
      {
        "code" : "410831004",
        "display" : "Rifapentine-containing product"
      }]
    }]
  }
}

```
