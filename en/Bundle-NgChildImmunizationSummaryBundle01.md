# Bundle - Example Immunization - Child Registration and Summary - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: Bundle - Example Immunization - Child Registration and Summary



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "NgChildImmunizationSummaryBundle01",
  "meta" : {
    "lastUpdated" : "2026-12-01T10:00:00+01:00",
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-bundle"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:00000000-0000-4000-8000-000000000006"
  },
  "type" : "document",
  "timestamp" : "2026-12-01T10:00:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:00000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "NgImmDocComposition01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-composition"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_NgImmDocComposition01\"> </a>Child registration and immunization summary. Authored by Mary Eze at Example Primary Health Centre on 1 December 2026.</div>"
      },
      "status" : "final",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "60591-5"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:00000000-0000-4000-8000-000000000002"
      },
      "date" : "2026-12-01T10:00:00+01:00",
      "author" : [{
        "reference" : "urn:uuid:00000000-0000-4000-8000-000000000003"
      }],
      "title" : "Child Registration and Immunization Summary",
      "custodian" : {
        "reference" : "urn:uuid:00000000-0000-4000-8000-000000000004"
      },
      "section" : [{
        "title" : "Problems",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11450-4"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Problem information unavailable.</div>"
        },
        "emptyReason" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
            "code" : "unavailable"
          }]
        }
      },
      {
        "title" : "Allergies and Intolerances",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "48765-2"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Allergy information unavailable.</div>"
        },
        "emptyReason" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
            "code" : "unavailable"
          }]
        }
      },
      {
        "title" : "Medications",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "10160-0"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Medication information unavailable.</div>"
        },
        "emptyReason" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
            "code" : "unavailable"
          }]
        }
      },
      {
        "title" : "Immunization History",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11369-6"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">BCG birth dose administered on 1 December 2026; lot DEMO-BCG-001; dose 0.05 mL.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:00000000-0000-4000-8000-000000000005"
        }]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:00000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "NgImmDocChild01",
      "meta" : {
        "lastUpdated" : "2026-10-01T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_NgImmDocChild01\"> </a>Ada Okafor, female, born 1 December 2026. Birth certificate: NPC-DEMO-IMM-001. Caregiver: Ngozi Okafor.</div>"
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
        "reference" : "urn:uuid:00000000-0000-4000-8000-000000000004"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:00000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "NgImmDocPractitioner01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_NgImmDocPractitioner01\"> </a>Mary Eze, vaccinator and document author.</div>"
      },
      "active" : true,
      "name" : [{
        "family" : "Eze",
        "given" : ["Mary"]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:00000000-0000-4000-8000-000000000004",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "NgImmDocFacility01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_NgImmDocFacility01\"> </a>Example Primary Health Centre (DEMO-PHC-001).</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/facility",
        "value" : "DEMO-PHC-001"
      }],
      "active" : true,
      "name" : "Example Primary Health Centre"
    }
  },
  {
    "fullUrl" : "urn:uuid:00000000-0000-4000-8000-000000000005",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmDocBCG01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmDocBCG01\"> </a>BCG birth dose administered on 1 December 2026; lot DEMO-BCG-001; dose 0.05 mL; vaccinator Mary Eze.</div>"
      },
      "status" : "completed",
      "vaccineCode" : {
        "coding" : [{
          "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
          "code" : "IMMZ.Z.DE1",
          "display" : "BCG birth dose"
        }]
      },
      "patient" : {
        "reference" : "urn:uuid:00000000-0000-4000-8000-000000000002"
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
          "reference" : "urn:uuid:00000000-0000-4000-8000-000000000003"
        }
      }],
      "protocolApplied" : [{
        "doseNumberPositiveInt" : 1
      }]
    }
  }]
}

```
