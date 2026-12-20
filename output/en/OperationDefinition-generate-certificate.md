# Generate Nigeria Core Certificate - Nigeria Core - FHIR Implementation Guide v0.1.0

## OperationDefinition: Generate Nigeria Core Certificate 



## Resource Content

```json
{
  "resourceType" : "OperationDefinition",
  "id" : "generate-certificate",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-OperationDefinition.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113884.3.9944.1.33.1"
    }
  }],
  "url" : "https://fhir-ig.digitalhealth.gov.ng/OperationDefinition/generate-certificate",
  "version" : "0.1.0",
  "name" : "NgGenerateCertificate",
  "title" : "Generate Nigeria Core Certificate",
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
  "description" : "Generates a certificate or certificate document for the Patient on which\nthe operation is invoked.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "affectsState" : true,
  "code" : "generate-certificate",
  "resource" : ["Patient"],
  "system" : false,
  "type" : false,
  "instance" : true
}

```
