# NG Patient Example - Immunization (Adolescent) - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Patient Example - Immunization (Adolescent)**

## Example Patient: NG Patient Example - Immunization (Adolescent)

Last updated: 2026-10-16 09:15:00+0000

Profile: [NG Patient](StructureDefinition-ng-patient.md)

Zainab Usman Female, DoB: 2014-03-21 ( mrn: NgAconsortRecordNumber#IMM-HPV-EX-0002)

-------

| | |
| :--- | :--- |
| Active: | true |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "NgPatient-Imm-002",
  "meta" : {
    "lastUpdated" : "2026-10-16T09:15:00Z",
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
  },
  "identifier" : [{
    "type" : {
      "coding" : [{
        "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs",
        "code" : "MRN"
      }]
    },
    "system" : "https://fhir-ig.digitalhealth.gov.ng/identifier/a-consort-mrn",
    "value" : "IMM-HPV-EX-0002"
  }],
  "active" : true,
  "name" : [{
    "family" : "Usman",
    "given" : ["Zainab"]
  }],
  "gender" : "female",
  "birthDate" : "2014-03-21"
}

```
