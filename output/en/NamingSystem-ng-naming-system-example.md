# Example NG NamingSystem with URI, OID, UUID and legacy identifier - Nigeria Core - FHIR Implementation Guide v0.1.0

## NamingSystem: Example NG NamingSystem with URI, OID, UUID and legacy identifier 



## Resource Content

```json
{
  "resourceType" : "NamingSystem",
  "id" : "ng-naming-system-example",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113884.3.9944.1.31.8"
    }
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url",
    "valueUri" : "https://fhir-ig.digitalhealth.gov.ng/NamingSystem/ng-naming-system-example"
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.version",
    "valueString" : "0.1.0"
  }],
  "name" : "NgExamplePersonIdentifier",
  "status" : "draft",
  "kind" : "identifier",
  "date" : "2026-08-16",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "responsible" : "Example issuing authority",
  "description" : "Fictional identifier namespace used solely to demonstrate alternate\nNamingSystem unique identifiers.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "usage" : "Example only. In a real FHIR Identifier, use the approved preferred URI\nfor Identifier.system.",
  "uniqueId" : [{
    "type" : "uri",
    "value" : "https://example.org/identifier/ng-person",
    "preferred" : true,
    "comment" : "Preferred representation for FHIR Identifier.system."
  },
  {
    "type" : "oid",
    "value" : "1.2.3.4.5",
    "preferred" : false,
    "comment" : "Illustrative OID only; not assigned for production."
  },
  {
    "type" : "uuid",
    "value" : "550e8400-e29b-41d4-a716-446655440000",
    "preferred" : false,
    "comment" : "Illustrative UUID only."
  },
  {
    "type" : "other",
    "value" : "NG-EXAMPLE-PERSON-ID",
    "preferred" : false,
    "comment" : "Illustrative legacy mnemonic; not suitable directly as Identifier.system."
  }]
}

```
