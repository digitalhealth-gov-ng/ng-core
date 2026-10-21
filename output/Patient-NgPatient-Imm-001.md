# NG Patient Example - Immunization (Infant) - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Patient Example - Immunization (Infant)**

## Example Patient: NG Patient Example - Immunization (Infant)

Last updated: 2026-10-16 09:00:00+0000

Profile: [NG Patient](StructureDefinition-ng-patient.md)

Chiamaka Okafor Female, DoB: 2026-07-10 ( birthcert: NgNationalInsuranceNumber#NPC-IMM-EX-0001)

-------

| | |
| :--- | :--- |
| Active: | true |
| Contact: | * Ngozi Okafor 
* [+2348000000101](tel:+2348000000101)
 |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "NgPatient-Imm-001",
  "meta" : {
    "lastUpdated" : "2026-10-16T09:00:00Z",
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
  },
  "identifier" : [{
    "type" : {
      "coding" : [{
        "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs",
        "code" : "BIRTHCERT"
      }]
    },
    "system" : "https://fhir-ig.digitalhealth.gov.ng/identifier/birth-cert",
    "value" : "NPC-IMM-EX-0001"
  }],
  "active" : true,
  "name" : [{
    "family" : "Okafor",
    "given" : ["Chiamaka"]
  }],
  "gender" : "female",
  "birthDate" : "2026-07-10",
  "contact" : [{
    "name" : {
      "family" : "Okafor",
      "given" : ["Ngozi"]
    },
    "telecom" : [{
      "system" : "phone",
      "value" : "+2348000000101"
    }]
  }]
}

```
