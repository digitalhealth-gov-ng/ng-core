# PCV 3 vaccine administered - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Immunization: PCV 3 vaccine administered

Pneumococcal Conjugate Vaccine (PCV 3) administered to Ada Okafor at the catch-up visit.



## Resource Content

```json
{
  "resourceType" : "Immunization",
  "id" : "NgImmUpdatedPCV301",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
  },
  "identifier" : [{
    "system" : "https://example.org/identifiers/immunization",
    "value" : "DEMO-IMM-001-CATCHUP-W14-PCV3"
  }],
  "status" : "completed",
  "vaccineCode" : {
    "coding" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
      "code" : "IMMZ.Z.DE15",
      "display" : "Pneumococcal Conjugate Vaccine (PCV 3)"
    }]
  },
  "patient" : {
    "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
  },
  "occurrenceDateTime" : "2027-04-10T09:15:00+01:00",
  "primarySource" : true,
  "lotNumber" : "DEMO-PCV-003",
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
  "note" : [{
    "text" : "Catch-up dose for missed 14-week appointment on 2027-03-09, administered on 2027-04-10."
  }],
  "protocolApplied" : [{
    "doseNumberPositiveInt" : 3
  }]
}

```
