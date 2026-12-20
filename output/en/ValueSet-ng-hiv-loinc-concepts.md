# NG HIV LOINC Concepts - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV LOINC Concepts (Experimental) 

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
  "id" : "ng-hiv-loinc-concepts",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-loinc-concepts",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.82"
  }],
  "version" : "0.1.0",
  "name" : "NgHivLOINCConceptsVS",
  "title" : "NG HIV LOINC Concepts",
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
  "description" : "Distinct LOINC concepts referenced by the supplied HIV ConceptMaps. Displays are omitted because authoritative LOINC names were not supplied.",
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
        "code" : "45256-5"
      },
      {
        "code" : "77978-5"
      },
      {
        "code" : "45257-3"
      },
      {
        "code" : "63936-9"
      },
      {
        "code" : "45237-5"
      },
      {
        "code" : "91382-2"
      },
      {
        "code" : "LA29252-6"
      },
      {
        "code" : "LA29253-4"
      },
      {
        "code" : "LA29947-1"
      },
      {
        "code" : "LA46-8"
      },
      {
        "code" : "LA35-1"
      },
      {
        "code" : "LA32466-7"
      },
      {
        "code" : "LA32467-5"
      },
      {
        "code" : "LA15568-1"
      },
      {
        "code" : "LA39-3"
      },
      {
        "code" : "63939-3"
      },
      {
        "code" : "67723-7"
      },
      {
        "code" : "LA26438-4"
      },
      {
        "code" : "LA26440-0"
      },
      {
        "code" : "LA15173-0"
      },
      {
        "code" : "LA26683-5"
      },
      {
        "code" : "81954-0"
      },
      {
        "code" : "39266-2"
      },
      {
        "code" : "45235-9"
      },
      {
        "code" : "18934-0"
      },
      {
        "code" : "LP73973-7"
      },
      {
        "code" : "LA4645-3"
      },
      {
        "code" : "45231-8"
      },
      {
        "code" : "47244-9"
      },
      {
        "code" : "LA8969-3"
      },
      {
        "code" : "LA8968-5"
      },
      {
        "code" : "LA8967-7"
      },
      {
        "code" : "101819-1"
      },
      {
        "code" : "56072-2"
      },
      {
        "code" : "25836-8"
      }]
    }]
  }
}

```
