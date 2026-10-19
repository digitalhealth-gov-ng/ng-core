# NG Clinical Status VS - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Clinical Status VS**

## ValueSet: NG Clinical Status VS 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-imm-clinical-status-vs | *Version*:0.0.0 |
| Active as of 2026-10-17 | *Computable Name*:NgImmClinicalStatusVS |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.48.117 | |

 
The outcome of the reaction 

 **References** 

* [NG Immunization Manage AEFI Questionnaire](Questionnaire-ng-imm-manage-aefi-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 Explanation of the columns that may appear on this page: 

| | |
| :--- | :--- |
| Level | A few code lists that FHIR defines are hierarchical - each code is assigned a level. In this scheme, some codes are under other codes, and imply that the code they are under also applies |
| System | The source of the definition of the code (when the value set draws in codes defined elsewhere) |
| Code | The code (used as the code in the resource instance) |
| Display | The display (used in the*display*element of a[Coding](http://hl7.org/fhir/R4/datatypes.html#Coding)). If there is no display, implementers should not simply display the code, but map the concept into their application |
| Definition | An explanation of the meaning of the concept |
| Comments | Additional notes about how to use the code |



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-imm-clinical-status-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-imm-clinical-status-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.117"
  }],
  "version" : "0.0.0",
  "name" : "NgImmClinicalStatusVS",
  "title" : "NG Clinical Status VS",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-10-17T23:04:28+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "The outcome of the reaction",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-clinical-status-cs"
    }]
  }
}

```
