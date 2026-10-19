# Example Ng PractitionerRole (MNCH Referral) - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Ng PractitionerRole (MNCH Referral)**

## Example PractitionerRole: Example Ng PractitionerRole (MNCH Referral)

Profile: [NG PractitionerRole](StructureDefinition-ng-practitioner-role.md)

Kehinde Adebayo (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-mdcn-cs#MDCN-45231): Obstetrician / ANC Clinician at Asokoro District Hospital (Secondary Hospital) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HOSPITAL1234)

-------

| | |
| :--- | :--- |
| Valid Period: | 2024-01-01 --> (ongoing) |
| Practitioner: | [Kehinde Adebayo (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-mdcn-cs#MDCN-45231)](Practitioner-NgPractitioner-001.md) |
| Organization: | [Asokoro District Hospital (Secondary Hospital) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HOSPITAL1234)](Organization-NgOrganization-001.md) |
| Role: | Obstetrician / ANC Clinician |



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "NgPractitionerRole-001",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner-role"]
  },
  "period" : {
    "start" : "2024-01-01"
  },
  "practitioner" : {
    "reference" : "Practitioner/NgPractitioner-001"
  },
  "organization" : {
    "reference" : "Organization/NgOrganization-001"
  },
  "code" : [{
    "text" : "Obstetrician / ANC Clinician"
  }]
}

```
