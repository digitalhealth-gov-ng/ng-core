# NG HIV SNOMED CT Concepts - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV SNOMED CT Concepts (Experimental) 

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
  "id" : "ng-hiv-snomed-ct-concepts",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-snomed-ct-concepts",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.98"
  }],
  "version" : "0.1.0",
  "name" : "NgHivSNOMEDCTConceptsVS",
  "title" : "NG HIV SNOMED CT Concepts",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-07-24",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Distinct valid SNOMED CT identifiers referenced by the supplied HIV ConceptMaps. Displays are omitted because authoritative SNOMED CT terms were not supplied.",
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
        "code" : "135818000"
      },
      {
        "code" : "135817005"
      },
      {
        "code" : "135815002"
      },
      {
        "code" : "87276001"
      },
      {
        "code" : "284473002"
      },
      {
        "code" : "315124004"
      },
      {
        "code" : "129019007"
      },
      {
        "code" : "410524007"
      },
      {
        "code" : "257622000"
      },
      {
        "code" : "276052003"
      },
      {
        "code" : "309895006"
      },
      {
        "code" : "394794000"
      },
      {
        "code" : "185483006"
      },
      {
        "code" : "1991000124105"
      },
      {
        "code" : "310391008"
      },
      {
        "code" : "76102007"
      },
      {
        "code" : "159799000"
      },
      {
        "code" : "106540006"
      },
      {
        "code" : "87447002"
      },
      {
        "code" : "446654005"
      },
      {
        "code" : "226034001"
      },
      {
        "code" : "410265008"
      }]
    }]
  }
}

```
