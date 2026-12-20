# Penta 2 vaccine administered - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Immunization: Penta 2 vaccine administered

Pentavalent 2 administered to Ada Okafor at the 10-week visit.



## Resource Content

```json
{
  "resourceType" : "Immunization",
  "id" : "NgImmUpdatedPenta201",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
  },
  "identifier" : [{
    "system" : "https://example.org/identifiers/immunization",
    "value" : "DEMO-IMM-001-W10-PENTA2"
  }],
  "status" : "completed",
  "vaccineCode" : {
    "coding" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
      "code" : "IMMZ.Z.DE11",
      "display" : "Pentavalent 2"
    }]
  },
  "patient" : {
    "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
  },
  "occurrenceDateTime" : "2027-02-09T09:10:00+01:00",
  "primarySource" : true,
  "lotNumber" : "DEMO-PENTA-002",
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
