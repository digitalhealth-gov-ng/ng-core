# Submit Nigeria Core Measure Report - Nigeria Core - FHIR Implementation Guide v0.1.0

## OperationDefinition: Submit Nigeria Core Measure Report 



## Resource Content

```json
{
  "resourceType" : "OperationDefinition",
  "id" : "submit-ng-report",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-OperationDefinition.identifier",
    "valueIdentifier" : {
      "system" : "urn:ietf:rfc:3986",
      "value" : "urn:oid:2.16.840.1.113884.3.9944.1.33.3"
    }
  }],
  "url" : "https://fhir-ig.digitalhealth.gov.ng/OperationDefinition/submit-ng-report",
  "version" : "0.1.0",
  "name" : "NgSubmitReport",
  "title" : "Submit Nigeria Core Measure Report",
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
  "description" : "Submits a Nigeria Core MeasureReport for validation and processing by the\nreceiving reporting service.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "affectsState" : true,
  "code" : "submit-ng-report",
  "resource" : ["Measure"],
  "system" : false,
  "type" : true,
  "instance" : false
}

```
