# BCG vaccine administered - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Immunization: BCG vaccine administered

BCG birth dose administered on 1 December 2026; lot DEMO-BCG-001; dose 0.05 mL; vaccinator Mary Eze.



## Resource Content

```json
{
  "resourceType" : "Immunization",
  "id" : "NgImmUpdatedBCG01",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
  },
  "identifier" : [{
    "system" : "https://example.org/identifiers/immunization",
    "value" : "DEMO-IMM-001-BIRTH-BCG"
  }],
  "status" : "completed",
  "vaccineCode" : {
    "coding" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
      "code" : "IMMZ.Z.DE1",
      "display" : "BCG birth dose"
    }]
  },
  "patient" : {
    "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
  },
  "occurrenceDateTime" : "2026-12-01",
  "primarySource" : true,
  "lotNumber" : "DEMO-BCG-001",
  "doseQuantity" : {
    "value" : 0.05,
    "unit" : "mL",
    "system" : "http://unitsofmeasure.org",
    "code" : "mL"
  },
  "performer" : [{
    "actor" : {
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000003"
    }
  }],
  "protocolApplied" : [{
    "doseNumberPositiveInt" : 1
  }]
}

```
