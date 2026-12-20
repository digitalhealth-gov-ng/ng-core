# NG Client Identifier VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Client Identifier VS 

 **References** 

* [NG Patient](StructureDefinition-ng-patient.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-client-identifier-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-client-identifier-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.11"
  }],
  "version" : "0.1.0",
  "name" : "NgClientIdentifierVS",
  "title" : "NG Client Identifier VS",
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
  "description" : "This ValueSet defines list of options for uniquely Identifting a Client",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs"
    }]
  }
}

```
