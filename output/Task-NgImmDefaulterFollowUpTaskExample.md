# NgImmDefaulterFollowUpTaskExample - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NgImmDefaulterFollowUpTaskExample**

## Example Task: NgImmDefaulterFollowUpTaskExample

Profile: [NG Task](StructureDefinition-ng-task.md)

**status**: Requested

**intent**: order

**code**: Trace child who missed scheduled immunization

**for**: [Chiamaka Okafor Female, DoB: 2026-07-10 ( birthcert: NgNationalInsuranceNumber#NPC-IMM-EX-0001)](Patient-NgPatient-Imm-001.md)

**authoredOn**: 2026-10-16 16:00:00+0100

**requester**: [Gwagwalada Model PHC (Primary Health Care Centre (Level 2)) (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-facility-type-cs#CLM-2025-0001)](Organization-NgOrganization-003.md)

**owner**: [Hauwa Garba (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-mdcn-cs#CHEW-12347)](Practitioner-NgPractitioner-003.md)

### Inputs

| | | |
| :--- | :--- | :--- |
| - | **Type** | **Value[x]** |
| * | Defaulter tracking questionnaire response | [Response to Questionnaire '->NG Immunization Defaulter Tracking Questionnaire' about '->Chiamaka Okafor Female, DoB: 2026-07-10 ( birthcert: NgNationalInsuranceNumber#NPC-IMM-EX-0001)'](Bundle-NgImmDefaulterTrackingTransactionBundleExample.md#urn-uuid-11111111-1111-4111-8111-111111111111) |



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "NgImmDefaulterFollowUpTaskExample",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-task"]
  },
  "status" : "requested",
  "intent" : "order",
  "code" : {
    "text" : "Trace child who missed scheduled immunization"
  },
  "for" : {
    "reference" : "Patient/NgPatient-Imm-001"
  },
  "authoredOn" : "2026-10-16T16:00:00+01:00",
  "requester" : {
    "reference" : "Organization/NgOrganization-003"
  },
  "owner" : {
    "reference" : "Practitioner/NgPractitioner-003"
  },
  "input" : [{
    "type" : {
      "text" : "Defaulter tracking questionnaire response"
    },
    "valueReference" : {
      "reference" : "urn:uuid:11111111-1111-4111-8111-111111111111"
    }
  }]
}

```
