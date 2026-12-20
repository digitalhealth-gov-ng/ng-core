# NG Electromechanical Medical Device Identifier VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Electromechanical Medical Device Identifier VS 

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
  "id" : "ng-device-identifier-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-device-identifier-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.16"
  }],
  "version" : "0.1.0",
  "name" : "NgDeviceIdentifierVS",
  "title" : "NG Electromechanical Medical Device Identifier VS",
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
  "description" : "ValueSet selecting the 50 hypothetical electromechanical medical device identifiers (leaf concepts only) from NgDeviceIdentifierCS. Excludes category/group nodes.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-device-identifier-cs"
    }]
  }
}

```
