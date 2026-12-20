# NG HIV ART Register Six-Month Outcomes - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV ART Register Six-Month Outcomes 

 **References** 

* [NG HIV National ART Register](StructureDefinition-NgHivArtRegister.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-art-register-outcome-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-art-register-outcome-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.40"
  }],
  "version" : "0.1.0",
  "name" : "NgHivArtRegisterOutcomeVS",
  "title" : "NG HIV ART Register Six-Month Outcomes",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-28",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Subset of the existing HIV ART follow-up statuses used in column A35 of the National ART Register.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-art-follow-up-status-cs",
      "concept" : [{
        "code" : "to",
        "display" : "Transfer out"
      },
      {
        "code" : "stop",
        "display" : "Stopped treatment"
      },
      {
        "code" : "dead",
        "display" : "Dead"
      },
      {
        "code" : "lost",
        "display" : "Lost to follow-up"
      }]
    }]
  }
}

```
