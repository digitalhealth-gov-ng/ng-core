# Service Hospital - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Service Hospital**

## Example Organization: Service Hospital

Profile: [NG Provider Organization](StructureDefinition-ng-provider-organization.md)

Port Harcourt Emergency Hospital (Healthcare Provider) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HCF-RI-0045)

-------

| | |
| :--- | :--- |
| Active: | true |
| Type: | Healthcare Provider |
| Contact Detail | * ph: 084-234-5678
* Emergency Services Wing Port Harcourt RI 
 |
| [NG Owner of Facility](StructureDefinition-ng-organization-owner.md) | Faith-based Institution Locations such as churches, musques, and traditional homes |



## Resource Content

```json
{
  "resourceType" : "Organization",
  "id" : "Organization-PortHarcourt-Hospital",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-provider-organization"]
  },
  "extension" : [{
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization-owner",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-organization-owner-cs",
        "code" : "faith-based"
      }]
    }
  }],
  "identifier" : [{
    "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs",
    "value" : "HCF-RI-0045"
  }],
  "active" : true,
  "type" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/organization-type",
      "code" : "prov",
      "display" : "Healthcare Provider"
    }]
  }],
  "name" : "Port Harcourt Emergency Hospital",
  "telecom" : [{
    "system" : "phone",
    "value" : "084-234-5678"
  }],
  "address" : [{
    "line" : ["Emergency Services Wing"],
    "city" : "Port Harcourt",
    "district" : "ri-emohua",
    "state" : "RI"
  }]
}

```
