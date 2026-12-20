# Bundle - Example Immunization - Child Summary Document - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: Bundle - Example Immunization - Child Summary Document



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "NgCompleteChildImmunizationSummaryBundle01",
  "meta" : {
    "lastUpdated" : "2027-04-10T10:00:00+01:00",
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-bundle"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:50000000-0000-4000-8000-000000000012"
  },
  "type" : "document",
  "timestamp" : "2027-04-10T10:00:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "NgImmUpdatedComposition01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-composition"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_NgImmUpdatedComposition01\"> </a>Updated immunization summary for Ada Okafor, authored by Mary Eze on 10 April 2027 at Example Primary Health Centre. Seven recorded administrations; completeness of the overall vaccination schedule is not established.</div>"
      },
      "identifier" : {
        "system" : "https://example.org/identifiers/composition",
        "value" : "DEMO-IMM-001-SUMMARY-20270410"
      },
      "status" : "final",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "60591-5"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
      },
      "date" : "2027-04-10T10:00:00+01:00",
      "author" : [{
        "reference" : "urn:uuid:50000000-0000-4000-8000-000000000003"
      }],
      "title" : "Updated Child Immunization Summary",
      "custodian" : {
        "reference" : "urn:uuid:50000000-0000-4000-8000-000000000004"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>1 December 2026: BCG birth dose.</p><p>9 February 2027: Pentavalent 2, OPV 2 and PCV 2.</p><p>10 April 2027: catch-up Pentavalent 3, OPV 3 and PCV 3, following the missed 9 March appointment and home visit on 8 April.</p><p>Seven documented administrations. Other doses are not established by this summary.</p></div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:50000000-0000-4000-8000-000000000005"
        },
        {
          "reference" : "urn:uuid:50000000-0000-4000-8000-000000000006"
        },
        {
          "reference" : "urn:uuid:50000000-0000-4000-8000-000000000007"
        },
        {
          "reference" : "urn:uuid:50000000-0000-4000-8000-000000000008"
        },
        {
          "reference" : "urn:uuid:50000000-0000-4000-8000-000000000009"
        },
        {
          "reference" : "urn:uuid:50000000-0000-4000-8000-000000000010"
        },
        {
          "reference" : "urn:uuid:50000000-0000-4000-8000-000000000011"
        }]
      },
      {
        "title" : "Plan of Care",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "18776-5"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Follow-up activity completed on 8 April 2027; child attended on 10 April and received the three recorded catch-up doses. Reconcile the remaining vaccination history and schedule before determining overall immunization status.</div>"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "NgImmUpdatedChild01",
      "meta" : {
        "lastUpdated" : "2026-11-11T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_NgImmUpdatedChild01\"> </a>Ada Okafor, female, born 1 December 2026. Birth certificate: NPC-DEMO-IMM-001. Caregiver: Ngozi Okafor.</div>"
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
        "reference" : "urn:uuid:50000000-0000-4000-8000-000000000004"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "NgImmUpdatedPractitioner01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_NgImmUpdatedPractitioner01\"> </a>Mary Eze, vaccinator.</div>"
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
    }
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000004",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "NgImmUpdatedFacility01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_NgImmUpdatedFacility01\"> </a>Example Primary Health Centre.</div>"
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
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000005",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmUpdatedBCG01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmUpdatedBCG01\"> </a>BCG birth dose administered on 1 December 2026; lot DEMO-BCG-001; dose 0.05 mL; vaccinator Mary Eze.</div>"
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
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000006",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmUpdatedPenta201",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmUpdatedPenta201\"> </a>Pentavalent 2 administered to Ada Okafor at the 10-week visit.</div>"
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
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000007",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmUpdatedOPV201",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmUpdatedOPV201\"> </a>Oral Polio Vaccine (OPV 2) administered to Ada Okafor at the 10-week visit.</div>"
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
        "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
      },
      "occurrenceDateTime" : "2027-02-09T09:12:00+01:00",
      "primarySource" : true,
      "lotNumber" : "DEMO-OPV-002",
      "doseQuantity" : {
        "value" : 2,
        "unit" : "drops",
        "system" : "http://unitsofmeasure.org",
        "code" : "[drp]"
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
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000008",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmUpdatedPCV201",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmUpdatedPCV201\"> </a>Pneumococcal Conjugate Vaccine (PCV 2) administered to Ada Okafor at the 10-week visit.</div>"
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
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000009",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmUpdatedPenta301",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmUpdatedPenta301\"> </a>Pentavalent 3 administered to Ada Okafor at the catch-up visit.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/immunization",
        "value" : "DEMO-IMM-001-CATCHUP-W14-PENTA3"
      }],
      "status" : "completed",
      "vaccineCode" : {
        "coding" : [{
          "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
          "code" : "IMMZ.Z.DE14",
          "display" : "Pentavalent 3"
        }]
      },
      "patient" : {
        "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
      },
      "occurrenceDateTime" : "2027-04-10T09:10:00+01:00",
      "primarySource" : true,
      "lotNumber" : "DEMO-PENTA-003",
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
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000010",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmUpdatedOPV301",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmUpdatedOPV301\"> </a>Oral Polio Vaccine (OPV 3) administered to Ada Okafor at the catch-up visit.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/immunization",
        "value" : "DEMO-IMM-001-CATCHUP-W14-OPV3"
      }],
      "status" : "completed",
      "vaccineCode" : {
        "coding" : [{
          "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
          "code" : "IMMZ.Z.DE13",
          "display" : "Oral Polio Vaccine (OPV 3)"
        }]
      },
      "patient" : {
        "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
      },
      "occurrenceDateTime" : "2027-04-10T09:12:00+01:00",
      "primarySource" : true,
      "lotNumber" : "DEMO-OPV-003",
      "doseQuantity" : {
        "value" : 2,
        "unit" : "drops",
        "system" : "http://unitsofmeasure.org",
        "code" : "[drp]"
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
  },
  {
    "fullUrl" : "urn:uuid:50000000-0000-4000-8000-000000000011",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgImmUpdatedPCV301",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgImmUpdatedPCV301\"> </a>Pneumococcal Conjugate Vaccine (PCV 3) administered to Ada Okafor at the catch-up visit.</div>"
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
  }]
}

```
