# Example Ng RelatedPerson (Another Brother) - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example RelatedPerson: Example Ng RelatedPerson (Another Brother)

Profile: [NG RelatedPerson](StructureDefinition-ng-related-person.md)

Chinedu Okafor - brother

-------

| | | | |
| :--- | :--- | :--- | :--- |
| Gender: | Male | Date of Birth: | 1990-01-20 |
| Patient: | [Kemi Adebayo Female, DoB: 1995-02-14 ( nin: NgNationalIdentityNumber#23456789012)](Patient-NgPatient-001.md) | | |
| Relationship: | brother | | |



## Resource Content

```json
{
  "resourceType" : "RelatedPerson",
  "id" : "NgRelatedPerson-003",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-related-person"]
  },
  "patient" : {
    "reference" : "Patient/NgPatient-001"
  },
  "relationship" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
      "code" : "BRO",
      "display" : "brother"
    }]
  }],
  "name" : [{
    "family" : "Okafor",
    "given" : ["Chinedu"]
  }],
  "gender" : "male",
  "birthDate" : "1990-01-20"
}

```
