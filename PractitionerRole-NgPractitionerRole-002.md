# Example Ng PractitionerRole (ePharmacy & Claims) - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Ng PractitionerRole (ePharmacy & Claims)**

## Example PractitionerRole: Example Ng PractitionerRole (ePharmacy & Claims)

Profile: [NG PractitionerRole](StructureDefinition-ng-practitioner-role.md)

Nkiru Okeke (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pcn-cs#PCN-45231): Pharmacist, Claims Submission Officer at Asokoro District Hospital (Secondary Hospital) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HOSPITAL1234)

-------

| | |
| :--- | :--- |
| Valid Period: | 2022-06-01 --> (ongoing) |
| Practitioner: | [Nkiru Okeke (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pcn-cs#PCN-45231)](Practitioner-NgPractitioner-002.md) |
| Organization: | [Asokoro District Hospital (Secondary Hospital) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HOSPITAL1234)](Organization-NgOrganization-001.md) |
| Role: | * Pharmacist
* Claims Submission Officer
 |



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "NgPractitionerRole-002",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner-role"]
  },
  "period" : {
    "start" : "2022-06-01"
  },
  "practitioner" : {
    "reference" : "Practitioner/NgPractitioner-002"
  },
  "organization" : {
    "reference" : "Organization/NgOrganization-001"
  },
  "code" : [{
    "text" : "Pharmacist"
  },
  {
    "text" : "Claims Submission Officer"
  }]
}

```
