# Bundle - Example Immunization - Defaulter Tracking Task Assignment - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: Bundle - Example Immunization - Defaulter Tracking Task Assignment



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "NgDefaulterTrackingTaskAssignmentBundle01",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-bundle"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:20000000-0000-4000-8000-000000000006"
  },
  "type" : "document",
  "timestamp" : "2027-04-07T09:05:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:20000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "NgDefTaskComposition01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-composition"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_NgDefTaskComposition01\"> </a>Defaulter follow-up assignment for Ada Okafor, documented by Mary Eze at Example Primary Health Centre.</div>"
      },
      "status" : "final",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "60591-5"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:20000000-0000-4000-8000-000000000002"
      },
      "date" : "2027-04-07T09:05:00+01:00",
      "author" : [{
        "reference" : "urn:uuid:20000000-0000-4000-8000-000000000003"
      }],
      "title" : "Immunization Defaulter Tracking Task Assignment",
      "custodian" : {
        "reference" : "urn:uuid:20000000-0000-4000-8000-000000000004"
      },
      "section" : [{
        "title" : "Defaulter Tracking and Follow-up",
        "code" : {
          "text" : "Immunization defaulter tracking and follow-up"
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">The 14-week visit scheduled for 9 March 2027 is not recorded. Mary Eze is assigned to follow up by 10 April 2027.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:20000000-0000-4000-8000-000000000005"
        }]
      },
      {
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
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:20000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "NgDefTaskChild01",
      "meta" : {
        "lastUpdated" : "2026-10-11T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_NgDefTaskChild01\"> </a>Ada Okafor, born 1 December 2026. Caregiver: Ngozi Okafor. Birth certificate: NPC-DEMO-IMM-001.</div>"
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
        "reference" : "urn:uuid:20000000-0000-4000-8000-000000000004"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:20000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "NgDefTaskWorker01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_NgDefTaskWorker01\"> </a>Mary Eze, designated immunization follow-up worker.</div>"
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
    "fullUrl" : "urn:uuid:20000000-0000-4000-8000-000000000004",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "NgDefTaskFacility01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_NgDefTaskFacility01\"> </a>Example Primary Health Centre.</div>"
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
    "fullUrl" : "urn:uuid:20000000-0000-4000-8000-000000000005",
    "resource" : {
      "resourceType" : "Task",
      "id" : "NgDefTaskAssignment01",
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_NgDefTaskAssignment01\"> </a>Follow-up requested by Example Primary Health Centre and assigned to Mary Eze on 7 April 2027. Verify Ada Okafor's 14-week vaccination status and arrange return if indicated. Target follow-up date: 10 April 2027.</div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/task",
        "value" : "DEMO-IMM-001-DEF-W14"
      }],
      "status" : "requested",
      "intent" : "order",
      "priority" : "routine",
      "code" : {
        "text" : "Immunization defaulter follow-up"
      },
      "description" : "Contact the caregiver, verify vaccination history, facilitate return for assessment and catch-up vaccination if indicated, and record the follow-up outcome.",
      "for" : {
        "reference" : "urn:uuid:20000000-0000-4000-8000-000000000002"
      },
      "authoredOn" : "2027-04-07T09:00:00+01:00",
      "lastModified" : "2027-04-07T09:00:00+01:00",
      "requester" : {
        "reference" : "urn:uuid:20000000-0000-4000-8000-000000000004"
      },
      "owner" : {
        "reference" : "urn:uuid:20000000-0000-4000-8000-000000000003"
      },
      "reasonCode" : {
        "text" : "No 14-week vaccination visit recorded by 7 April 2027. Verify status before classifying doses as missed."
      },
      "input" : [{
        "type" : {
          "text" : "Scheduled vaccination date"
        },
        "valueDate" : "2027-03-09"
      },
      {
        "type" : {
          "text" : "Follow-up target date"
        },
        "valueDate" : "2027-04-10"
      }]
    }
  }]
}

```
