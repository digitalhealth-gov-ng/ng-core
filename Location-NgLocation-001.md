# Example Asokoro OPD - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Example Asokoro OPD**

## Example Location: Example Asokoro OPD

Profile: [NG Location](StructureDefinition-ng-location.md)

Asokoro OPD (Secondary Hospital)

-------

| | |
| :--- | :--- |
| Status: | Active |
| Type: | Secondary Hospital |
| Address: | Yakubu Gowon Crescent, Asokoro Abuja Municipal Area Council FC NG |
| Contact Detail | [+234-800-111-2222](tel:+234-800-111-2222) |
| Position: | 9.043, 7.516 |
| Managed By: | [Asokoro District Hospital (Secondary Hospital) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#HOSPITAL1234)](Organization-NgOrganization-001.md) |



## Resource Content

```json
{
  "resourceType" : "Location",
  "id" : "NgLocation-001",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location"]
  },
  "status" : "active",
  "name" : "Asokoro OPD",
  "type" : [{
    "coding" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs",
      "code" : "hospital",
      "display" : "Secondary Hospital"
    }]
  }],
  "telecom" : [{
    "system" : "phone",
    "value" : "+234-800-111-2222"
  }],
  "address" : {
    "line" : ["Yakubu Gowon Crescent, Asokoro"],
    "city" : "Abuja Municipal Area Council",
    "district" : "fc-municipal",
    "state" : "FC",
    "country" : "NG"
  },
  "position" : {
    "longitude" : 7.516,
    "latitude" : 9.043
  },
  "managingOrganization" : {
    "reference" : "Organization/NgOrganization-001"
  }
}

```
