# TB Screening Specimen Type Codes ValueSet - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: TB Screening Specimen Type Codes ValueSet 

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
  "id" : "ng-tb-screening-specimen-type-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-tb-screening-specimen-type-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.157"
  }],
  "version" : "0.1.0",
  "name" : "NgTBScreeningSpecimenTypeVS",
  "title" : "TB Screening Specimen Type Codes ValueSet",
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
  "description" : "A list of codes describing the specimen types that can be taken during TB Screening for the laboratory examination.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v2-0487",
      "version" : "3.0.0",
      "concept" : [{
        "code" : "PLAS",
        "display" : "Plasma"
      },
      {
        "code" : "SER",
        "display" : "Serum"
      },
      {
        "code" : "BLD",
        "display" : "Whole blood"
      },
      {
        "code" : "SKN",
        "display" : "Skin"
      }]
    }]
  }
}

```
