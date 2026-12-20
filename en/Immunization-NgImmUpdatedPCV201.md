# PCV 2 vaccine administered - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Immunization: PCV 2 vaccine administered

Pneumococcal Conjugate Vaccine (PCV 2) administered to Ada Okafor at the 10-week visit.



## Resource Content

```json
{
  "resourceType" : "Immunization",
  "id" : "NgImmUpdatedPCV201",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
  },
  "identifier" : [{
    "system" : "https://example.org/identifiers/immunization",
    "value" : "DEMO-IMM-001-W10-PCV2"
  }],
  "status" : "completed",
  "vaccineCode" : {
    "coding" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
      "code" : "IMMZ.Z.DE10",
      "display" : "Pneumococcal Conjugate Vaccine (PCV 2)"
    }]
  },
  "patient" : {
    "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
  },
  "occurrenceDateTime" : "2027-02-09T09:15:00+01:00",
  "primarySource" : true,
  "lotNumber" : "DEMO-PCV-002",
  "doseQuantity" : {
    "value" : 0.5,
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
    "doseNumberPositiveInt" : 2
  }]
}

```
