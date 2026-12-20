# Generate Nigeria Core Patient Summary - Nigeria Core - FHIR Implementation Guide v0.1.0

## OperationDefinition: Generate Nigeria Core Patient Summary 



## Resource Content

```json
{
  "resourceType" : "OperationDefinition",
  "id" : "generate-ng-patient-summary",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-OperationDefinition.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113884.3.9944.1.33.2"
    }
  }],
  "url" : "https://fhir-ig.digitalhealth.gov.ng/OperationDefinition/generate-ng-patient-summary",
  "version" : "0.1.0",
  "name" : "NgGeneratePatientSummary",
  "title" : "Generate Nigeria Core Patient Summary",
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
  "description" : "Generates a Nigeria Core patient summary for the Patient on which the\noperation is invoked.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "affectsState" : false,
  "code" : "generate-ng-patient-summary",
  "resource" : ["Patient"],
  "system" : false,
  "type" : false,
  "instance" : true
}

```
