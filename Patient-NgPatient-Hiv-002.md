# NG Patient Example - HIV Care (Pseudonymized) - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Patient Example - HIV Care (Pseudonymized)**

## Example Patient: NG Patient Example - HIV Care (Pseudonymized)

Last updated: 2026-10-16 09:45:00+0000

Profile: [NG Patient](StructureDefinition-ng-patient.md)

HIV-002 Client Female, DoB Unknown ( Pseudonymized Identifier: NgPseudoNumber#PSN-HIV-EX-0002)

-------

| | |
| :--- | :--- |
| Active: | true |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "NgPatient-Hiv-002",
  "meta" : {
    "lastUpdated" : "2026-10-16T09:45:00Z",
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
  },
  "identifier" : [{
    "type" : {
      "coding" : [{
        "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs",
        "code" : "PSEUDONYM"
      }]
    },
    "system" : "https://fhir-ig.digitalhealth.gov.ng/identifier/pseudo",
    "value" : "PSN-HIV-EX-0002"
  }],
  "active" : true,
  "name" : [{
    "family" : "Client",
    "given" : ["HIV-002"]
  }],
  "gender" : "female"
}

```
