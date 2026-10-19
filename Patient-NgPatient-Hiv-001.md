# NG Patient Example - HIV Care (Adult) - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Patient Example - HIV Care (Adult)**

## Example Patient: NG Patient Example - HIV Care (Adult)

Last updated: 2026-10-16 09:30:00+0000

Profile: [NG Patient](StructureDefinition-ng-patient.md)

Tunde Adeyemi Male, DoB: 1991-08-12 ( mrn: NgAconsortRecordNumber#HIV-ART-EX-0001)

-------

| | |
| :--- | :--- |
| Active: | true |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "NgPatient-Hiv-001",
  "meta" : {
    "lastUpdated" : "2026-10-16T09:30:00Z",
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
    "value" : "HIV-ART-EX-0001"
  }],
  "active" : true,
  "name" : [{
    "family" : "Adeyemi",
    "given" : ["Tunde"]
  }],
  "gender" : "male",
  "birthDate" : "1991-08-12"
}

```
