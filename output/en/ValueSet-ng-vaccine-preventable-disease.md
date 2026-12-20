# Nigeria Vaccine Preventable Diseases - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: Nigeria Vaccine Preventable Diseases 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

No formal definition provided for this value set

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-vaccine-preventable-disease",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-vaccine-preventable-disease",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.168"
  }],
  "version" : "0.1.0",
  "name" : "NGVaccinePreventableDiseaseVS",
  "title" : "Nigeria Vaccine Preventable Diseases",
  "status" : "draft",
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
  "description" : "Diseases targeted by vaccines included in the Nigeria immunization program.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }]
}

```
