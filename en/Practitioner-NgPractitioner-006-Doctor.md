# Triage Nurse at a PHC - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Practitioner: Triage Nurse at a PHC

Profile: [NG Practitioner](StructureDefinition-ng-practitioner.md)

Akon Aderemi (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-mdcn-cs#PRSN-9C4E-7B12-OB01)

-------

| | | | |
| :--- | :--- | :--- | :--- |
| Active: | true | Date of Birth: | 1980-01-01 |
| Qualification: | GP* Valid Period: 2010-01-01 --> (ongoing)
 | | |



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "NgPractitioner-006-Doctor",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
  },
  "identifier" : [{
    "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-mdcn-cs",
    "value" : "PRSN-9C4E-7B12-OB01"
  }],
  "active" : true,
  "name" : [{
    "family" : "Aderemi",
    "given" : ["Akon"]
  }],
  "birthDate" : "1980-01-01",
  "qualification" : [{
    "code" : {
      "text" : "GP"
    },
    "period" : {
      "start" : "2010-01-01"
    }
  }]
}

```
