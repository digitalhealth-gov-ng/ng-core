# Bundle - Example Immunization - Week 10 Vaccination Encounter Transaction - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: Bundle - Example Immunization - Week 10 Vaccination Encounter Transaction



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "NgVaccinationEncounterWeek10Bundle01",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-bundle"]
  },
  "type" : "transaction",
  "timestamp" : "2027-02-09T09:30:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "NgImmW10Child01",
      "meta" : {
        "lastUpdated" : "2026-12-01T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_NgImmW10Child01\"> </a>Ada Okafor, female, born 1 December 2026. Birth certificate: NPC-DEMO-IMM-001. Caregiver: Ngozi Okafor.</div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs",
            "code" : "BIRTHCERT"
          }]
        },
        "system" : "https://fhir-ig.digitalhealth.gov.ng/identifier/birth-cert",
        "value" : "NPC-DEMO-IMM-001"
      }],
      "active" : true,
      "name" : [{
        "family" : "Okafor",
        "given" : ["Ada"]
      }],
      "gender" : "female",
      "birthDate" : "2026-12-01",
      "contact" : [{
        "name" : {
          "family" : "Okafor",
          "given" : ["Ngozi"]
        }
      }],
      "managingOrganization" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000003"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "Patient",
      "ifNoneExist" : "identifier=https%3A%2F%2Ffhir-ig.digitalhealth.gov.ng%2Fidentifier%2Fbirth-cert%7CNPC-DEMO-IMM-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "NgImmW10Practitioner01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_NgImmW10Practitioner01\"> </a>Mary Eze, vaccinator.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/practitioner",
        "value" : "DEMO-VACCINATOR-001"
      }],
      "active" : true,
      "name" : [{
        "family" : "Eze",
        "given" : ["Mary"]
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Practitioner",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fpractitioner%7CDEMO-VACCINATOR-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "NgImmW10Facility01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_NgImmW10Facility01\"> </a>Example Primary Health Centre.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/facility",
        "value" : "DEMO-PHC-001"
      }],
      "active" : true,
      "name" : "Example Primary Health Centre"
    },
    "request" : {
      "method" : "POST",
      "url" : "Organization",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Ffacility%7CDEMO-PHC-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000004",
    "resource" : {
      "resourceType" : "Location",
      "id" : "NgImmW10Location01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Location_NgImmW10Location01\"> </a>Immunization room at Example Primary Health Centre.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/location",
        "value" : "DEMO-PHC-001-IMM"
      }],
      "status" : "active",
      "name" : "Example PHC Immunization Room",
      "mode" : "instance",
      "managingOrganization" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000003"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "Location",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Flocation%7CDEMO-PHC-001-IMM"
    }
  },
  {
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000005",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "NgImmW10Encounter01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Encounter_NgImmW10Encounter01\"> </a>10-week vaccination encounter for Ada Okafor on 9 February 2027.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/encounter",
        "value" : "DEMO-IMM-001-W10"
      }],
      "status" : "finished",
      "class" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "AMB"
      },
      "subject" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000001"
      },
      "participant" : [{
        "individual" : {
          "reference" : "urn:uuid:10000000-0000-4000-8000-000000000002"
        }
      }],
      "period" : {
        "start" : "2027-02-09T09:00:00+01:00",
        "end" : "2027-02-09T09:30:00+01:00"
      },
      "location" : [{
        "location" : {
          "reference" : "urn:uuid:10000000-0000-4000-8000-000000000004"
        }
      }],
      "serviceProvider" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000003"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "Encounter",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fencounter%7CDEMO-IMM-001-W10"
    }
  },
  {
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000006",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmW10Penta201",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmW10Penta201\"> </a>Pentavalent 2 administered to Ada Okafor at the 10-week visit.</div>"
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
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000001"
      },
      "encounter" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000005"
      },
      "occurrenceDateTime" : "2027-02-09T09:10:00+01:00",
      "primarySource" : true,
      "location" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000004"
      },
      "lotNumber" : "DEMO-PENTA-002",
      "doseQuantity" : {
        "value" : 0.5,
        "unit" : "mL",
        "system" : "http://unitsofmeasure.org",
        "code" : "mL"
      },
      "performer" : [{
        "actor" : {
          "reference" : "urn:uuid:10000000-0000-4000-8000-000000000002"
        }
      }],
      "protocolApplied" : [{
        "doseNumberPositiveInt" : 2
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Immunization",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fimmunization%7CDEMO-IMM-001-W10-PENTA2"
    }
  },
  {
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000007",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmW10OPV201",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmW10OPV201\"> </a>Oral Polio Vaccine (OPV 2) administered to Ada Okafor at the 10-week visit.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/immunization",
        "value" : "DEMO-IMM-001-W10-OPV2"
      }],
      "status" : "completed",
      "vaccineCode" : {
        "coding" : [{
          "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
          "code" : "IMMZ.Z.DE9",
          "display" : "Oral Polio Vaccine (OPV 2)"
        }]
      },
      "patient" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000001"
      },
      "encounter" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000005"
      },
      "occurrenceDateTime" : "2027-02-09T09:12:00+01:00",
      "primarySource" : true,
      "location" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000004"
      },
      "lotNumber" : "DEMO-OPV-002",
      "doseQuantity" : {
        "value" : 2,
        "unit" : "drops",
        "system" : "http://unitsofmeasure.org",
        "code" : "[drp]"
      },
      "performer" : [{
        "actor" : {
          "reference" : "urn:uuid:10000000-0000-4000-8000-000000000002"
        }
      }],
      "protocolApplied" : [{
        "doseNumberPositiveInt" : 2
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Immunization",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fimmunization%7CDEMO-IMM-001-W10-OPV2"
    }
  },
  {
    "fullUrl" : "urn:uuid:10000000-0000-4000-8000-000000000008",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmW10PCV201",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmW10PCV201\"> </a>Pneumococcal Conjugate Vaccine (PCV 2) administered to Ada Okafor at the 10-week visit.</div>"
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
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000001"
      },
      "encounter" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000005"
      },
      "occurrenceDateTime" : "2027-02-09T09:15:00+01:00",
      "primarySource" : true,
      "location" : {
        "reference" : "urn:uuid:10000000-0000-4000-8000-000000000004"
      },
      "lotNumber" : "DEMO-PCV-002",
      "doseQuantity" : {
        "value" : 0.5,
        "unit" : "mL",
        "system" : "http://unitsofmeasure.org",
        "code" : "mL"
      },
      "performer" : [{
        "actor" : {
          "reference" : "urn:uuid:10000000-0000-4000-8000-000000000002"
        }
      }],
      "protocolApplied" : [{
        "doseNumberPositiveInt" : 2
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Immunization",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fimmunization%7CDEMO-IMM-001-W10-PCV2"
    }
  }]
}

```
