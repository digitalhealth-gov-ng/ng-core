# Verify Nigeria Core Certificate - Nigeria Core - FHIR Implementation Guide v0.1.0

## OperationDefinition: Verify Nigeria Core Certificate 



## Resource Content

```json
{
  "resourceType" : "OperationDefinition",
  "id" : "verify-certificate",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-OperationDefinition.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113884.3.9944.1.33.4"
    }
  }],
  "url" : "https://fhir-ig.digitalhealth.gov.ng/OperationDefinition/verify-certificate",
  "version" : "0.1.0",
  "name" : "NgVerifyCertificate",
  "title" : "Verify Nigeria Core Certificate",
  "status" : "draft",
  "kind" : "operation",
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
  "description" : "Verifies the authenticity and integrity of a certificate represented by\nthe DocumentReference on which the operation is invoked.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "affectsState" : false,
  "code" : "verify-certificate",
  "resource" : ["DocumentReference"],
  "system" : false,
  "type" : false,
  "instance" : true
}

```
