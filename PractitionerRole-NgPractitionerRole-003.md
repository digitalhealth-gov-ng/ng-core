# Example Ng PractitionerRole (Medical Devices) - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Ng PractitionerRole (Medical Devices)**

## Example PractitionerRole: Example Ng PractitionerRole (Medical Devices)

Profile: [NG PractitionerRole](StructureDefinition-ng-practitioner-role.md)

Hauwa Garba (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-mdcn-cs#CHEW-12347): Device Operator (CHEW), Community Health Extension Worker at Asokoro District Hospital (Secondary Hospital) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HOSPITAL1234)

-------

| | |
| :--- | :--- |
| Valid Period: | 2023-03-15 --> (ongoing) |
| Practitioner: | [Hauwa Garba (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-mdcn-cs#CHEW-12347)](Practitioner-NgPractitioner-003.md) |
| Organization: | [Asokoro District Hospital (Secondary Hospital) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HOSPITAL1234)](Organization-NgOrganization-001.md) |
| Role: | * Device Operator (CHEW)
* Community Health Extension Worker
 |



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "NgPractitionerRole-003",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner-role"]
  },
  "period" : {
    "start" : "2023-03-15"
  },
  "practitioner" : {
    "reference" : "Practitioner/NgPractitioner-003"
  },
  "organization" : {
    "reference" : "Organization/NgOrganization-001"
  },
  "code" : [{
    "text" : "Device Operator (CHEW)"
  },
  {
    "text" : "Community Health Extension Worker"
  }]
}

```
